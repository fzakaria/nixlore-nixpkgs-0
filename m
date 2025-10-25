From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprfreeze: init at 1.2.0
Date: Sat, 25 Oct 2025 02:16:36 +0000
Message-ID: <454367.rc2462353319@nixpkgs.nixlore.dev>
In-Reply-To: <454367.patch.86a92e49c4aa@nixpkgs.nixlore.dev>
References: <454367@nixpkgs.nixlore.dev> <454367.patch.86a92e49c4aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454367#discussion_r2462353319
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprfreeze/package.nix b/pkgs/by-name/hy/hyprfreeze/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "hyprfreeze";
> +  version = "1.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "Zerodya";
> +    repo = pname;
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
