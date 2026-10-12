From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] craft-fonts: init at 0.1.0
Date: Mon, 12 Oct 2026 21:51:29 +0000
Message-ID: <572622.rc4252642814@nixpkgs.nixlore.dev>
In-Reply-To: <572622.patch.67570627dc6a@nixpkgs.nixlore.dev>
References: <572622@nixpkgs.nixlore.dev> <572622.patch.67570627dc6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572622#discussion_r4252642814
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/craft-fonts/package.nix b/pkgs/by-name/cr/craft-fonts/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  stdenvNoCC,
> +  fetchFromGitHub,
> +  installFonts,
> +}:
> +
> +stdenvNoCC.mkDerivation {
> +  pname = "craft-fonts";
> +  version = "0.1.0";

Actually [the README on versions](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning) says that this line (of mine, originally) should be, :

`version = "0-unstable-2026-10-11";` (date of the referenced commit)

(due to upstream not having done any release / version tag)
