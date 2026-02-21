From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mensa-sh: init at 0.1.4
Date: Sat, 21 Feb 2026 00:27:29 +0000
Message-ID: <491730.rc2835583607@nixpkgs.nixlore.dev>
In-Reply-To: <491730.patch.0cf131ee4e3b@nixpkgs.nixlore.dev>
References: <491730@nixpkgs.nixlore.dev> <491730.patch.0cf131ee4e3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491730#discussion_r2835583607
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mensa-sh/package.nix b/pkgs/by-name/me/mensa-sh/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +  glib-networking,
> +  fetchFromGitHub,
> +  nix-update-script,
> +  ...
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "mensa-sh";
> +  version = "0.1.4";

```suggestion
  version = "0.1.4";
  strictDeps = true;
```
adding strictDeps would be ideal
