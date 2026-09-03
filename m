From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dfdisk: init at 0.1.2
Date: Thu, 03 Sep 2026 18:54:36 +0000
Message-ID: <559587.rc3927698683@nixpkgs.nixlore.dev>
In-Reply-To: <559587.patch.878d35faeef1@nixpkgs.nixlore.dev>
References: <559587@nixpkgs.nixlore.dev> <559587.patch.878d35faeef1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559587#discussion_r3927698683
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/df/dfdisk/package.nix b/pkgs/by-name/df/dfdisk/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +        ]
> +      }
> +  '';
> +
> +  meta = with lib; {
> +    description = "Modern forensic disk imaging, damaged media rescue and conversion CLI/TUI tool";
> +    homepage = "https://github.com/tylerstyle/dfdisk";
> +    changelog = "https://github.com/tylerstyle/dfdisk/releases/tag/v${version}";

```suggestion
    changelog = "https://github.com/tylerstyle/dfdisk/releases/tag/${finalAttrs.src.tag}";
```
