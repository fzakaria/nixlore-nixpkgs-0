From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/treefmt: use wrapper from `pkgs.treefmt`
Date: Sat, 13 Jun 2026 08:14:47 +0000
Message-ID: <530947.rc3407663486@nixpkgs.nixlore.dev>
In-Reply-To: <530947.patch.b36cb1bb91ac@nixpkgs.nixlore.dev>
References: <530947@nixpkgs.nixlore.dev> <530947.patch.b36cb1bb91ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530947#discussion_r3407663486
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/treefmt.nix b/ci/treefmt.nix
> @@ -1,122 +1,179 @@
> [...]
> +          "*.mts"
> +          "*.cjs"
> +          "*.cts"
> +          "*.jsx"
> +          "*.tsx"
> +          "*.d.ts"
> +          "*.d.cts"
> +          "*.d.mts"

all of these are also absent, remove them too? or leave, in case someone decides to create some?
(at least remove `.d.?ts`, AFAIU those are supposed to be generated instead of written manually)
