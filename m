From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wmidump: init at 0-unstable-2026-03-13
Date: Fri, 25 Jul 2025 15:38:40 +0000
Message-ID: <427818.rc2231452358@nixpkgs.nixlore.dev>
In-Reply-To: <427818.rc2228237651@nixpkgs.nixlore.dev>
References: <427818@nixpkgs.nixlore.dev> <427818.rc2228237651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427818#discussion_r2231452358
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wm/wmidump/package.nix b/pkgs/by-name/wm/wmidump/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  # so we'll use the commit number as one.
> +  version = "17";
> +
> +  src = fetchFromGitHub {
> +    owner = "iksaif";
> +    repo = "wmidump";
> +    rev = "ae728927dd5b32d965a25660bb68a4c781eb5103";
> +    sha256 = "sha256-BFNZSpa70lzw52qT6+sB3tRUgCq9e1XmVyxh7J+AjQk=";

No need to comment on every note, just press "Resolve conversation". We get notified on your pushes anyway
