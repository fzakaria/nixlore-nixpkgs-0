From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hail: init at 0.2.2
Date: Wed, 06 Aug 2025 03:01:29 +0000
Message-ID: <430819.rc2255748506@nixpkgs.nixlore.dev>
In-Reply-To: <430819.patch.7468c6558584@nixpkgs.nixlore.dev>
References: <430819@nixpkgs.nixlore.dev> <430819.patch.7468c6558584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430819#discussion_r2255748506
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hail/package.nix b/pkgs/by-name/ha/hail/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Minimal speedrun timer";
> +    homepage = "https://codeberg.org/periwinkle/hail";
> +    changelog = "https://codeberg.org/periwinkle/hail/releases/tag/${finalAttrs.src.tag}";

https://github.com/NixOS/nixpkgs/issues/367739
```suggestion
    changelog = "https://codeberg.org/periwinkle/hail/releases/tag/${finalAttrs.version}";
```
