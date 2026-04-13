From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] itgmania: add new package scope for themes, update to 1.2.1
Date: Mon, 13 Apr 2026 13:29:28 +0000
Message-ID: <501591.rc3073303285@nixpkgs.nixlore.dev>
In-Reply-To: <501591.patch.0179c4859ca0@nixpkgs.nixlore.dev>
References: <501591@nixpkgs.nixlore.dev> <501591.patch.0179c4859ca0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501591#discussion_r3073303285
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/it/itgmania/themes/itg2-sm5.nix b/pkgs/by-name/it/itgmania/themes/itg2-sm5.nix
> @@ -0,0 +1,31 @@
> [...]
> +    repo = "In-The-Groove2-SM5";
> +    rev = "e25f1a44efa55cd2247891f40633403910b75d21";
> +    hash = "sha256-FMyT7ZA/1cqiClXDvD7CmJlOFaaWnPLuOuei6fsbzg8=";
> +  };
> +
> +  postInstall = ''
> +    mkdir -p "$out/itgmania/Themes/${finalAttrs.pname}"
> +    mv * "$out/itgmania/Themes/${finalAttrs.pname}"

```suggestion
    mkdir -p "$out/itgmania/Themes/itg2-sm5"
    mv * "$out/itgmania/Themes/itg2-sm5"
```
