From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] swhkd: add package and module
Date: Tue, 23 Apr 2024 09:23:23 +0000
Message-ID: <306159.rc1575938030@nixpkgs.nixlore.dev>
In-Reply-To: <306159.patch.de952769e4e0@nixpkgs.nixlore.dev>
References: <306159@nixpkgs.nixlore.dev> <306159.patch.de952769e4e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306159#discussion_r1575938030
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swhkd/package.nix b/pkgs/by-name/sw/swhkd/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +    meta = with lib; {
> +        description = "A drop-in replacement for sxhkd that works with wayland";
> +        homepage = "https://github.com/waycrate/swhkd";
> +        changelog = "https://github.com/waycrate/swhkd/blob/${src.rev}/CHANGELOG.md";
> +        license = licenses.bsd2;
> +        maintainers = with maintainers; [ binarycat ];
> +      };

```suggestion
      description = "A drop-in replacement for sxhkd that works with wayland";
      homepage = "https://github.com/waycrate/swhkd";
      changelog = "https://github.com/waycrate/swhkd/blob/${src.rev}/CHANGELOG.md";
      license = licenses.bsd2;
      maintainers = with maintainers; [ binarycat ];
    };
```
