From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picocrypt-ng: init at 2.00
Date: Sat, 30 Aug 2025 18:59:20 +0000
Message-ID: <438587.rc2312062775@nixpkgs.nixlore.dev>
In-Reply-To: <438587.patch.f9dc3b0ad016@nixpkgs.nixlore.dev>
References: <438587@nixpkgs.nixlore.dev> <438587.patch.f9dc3b0ad016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438587#discussion_r2312062775
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/picocrypt-ng/package.nix b/pkgs/by-name/pi/picocrypt-ng/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +      categories = [ "Utility" ];
> +    })
> +  ];
> +
> +  meta = {
> +    description = "Very small, very simple, yet very secure encryption tool";
> +    homepage = "https://github.com/Picocrypt/Picocrypt-NG";
> +    changelog = "https://github.com/Picocrypt/Picocrypt-NG/blob/${finalAttrs.version}/Changelog.md";

```suggestion
    homepage = "https://github.com/Picocrypt-NG/Picocrypt-NG";
    changelog = "https://github.com/Picocrypt-NG/Picocrypt-NG/blob/${finalAttrs.version}/Changelog.md";
```
