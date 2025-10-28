From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ltspice: init at 24.1.10
Date: Tue, 28 Oct 2025 12:59:24 +0000
Message-ID: <453532.rc2469488406@nixpkgs.nixlore.dev>
In-Reply-To: <453532.patch.7942113f43d0@nixpkgs.nixlore.dev>
References: <453532@nixpkgs.nixlore.dev> <453532.patch.7942113f43d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453532#discussion_r2469488406
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lt/ltspice/package.nix b/pkgs/by-name/lt/ltspice/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +  makeDesktopItem,
> +  copyDesktopItems,
> +}:
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "ltspice";
> +  version = "24.1.10";
> +  src = fetchurl {
> +    url = "https://ltspice.analog.com/software/LTspice64.msi";

```suggestion
    url = "https://web.archive.org/web/20250628214512/https://ltspice.analog.com/software/LTspice64.msi";
```
