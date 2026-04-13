From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] itgmania: add new package scope for themes, update to 1.2.1
Date: Mon, 13 Apr 2026 13:29:37 +0000
Message-ID: <501591.rc3073304178@nixpkgs.nixlore.dev>
In-Reply-To: <501591.patch.0179c4859ca0@nixpkgs.nixlore.dev>
References: <501591@nixpkgs.nixlore.dev> <501591.patch.0179c4859ca0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501591#discussion_r3073304178
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/it/itgmania/themes/digital-dance.nix b/pkgs/by-name/it/itgmania/themes/digital-dance.nix
> @@ -0,0 +1,31 @@
> [...]
> +    repo = "Digital-Dance-ITGMania";
> +    rev = "ae15887527f59b009e88f88cc1add6b1f81400ad";
> +    hash = "sha256-IvnxCgQ8/Aw/SP5c8di3/HBwIiGPTxxJp3/BY/ySygU=";
> +  };
> +
> +  postInstall = ''
> +    mkdir -p "$out/itgmania/Themes/${finalAttrs.pname}"
> +    mv * "$out/itgmania/Themes/${finalAttrs.pname}"

```suggestion
    mkdir -p "$out/itgmania/Themes/digital-dance"
    mv * "$out/itgmania/Themes/digital-dance"
```
