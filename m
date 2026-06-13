From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frp: 0.66.0 -> 0.69.1
Date: Sat, 13 Jun 2026 19:45:39 +0000
Message-ID: <516105.rc3408514347@nixpkgs.nixlore.dev>
In-Reply-To: <516105.patch.1c02cdae7b15@nixpkgs.nixlore.dev>
References: <516105@nixpkgs.nixlore.dev> <516105.patch.1c02cdae7b15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516105#discussion_r3408514347
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/frp/dashboard.nix b/pkgs/by-name/fr/frp/dashboard.nix
> @@ -0,0 +1,34 @@
> [...]
> +  buildNpmPackage,
> +  src,
> +  version,
> +}:
> +let
> +  builder =
> +    name:
> +    buildNpmPackage {

No meta attribute set. This lacks a description a license, etc. It can probably inherit much from frp itself.
