From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] feishin: 0.12.6 -> 0.20.0
Date: Mon, 04 Aug 2025 15:22:06 +0000
Message-ID: <428283.rc2251824579@nixpkgs.nixlore.dev>
In-Reply-To: <428283.patch.5a6811ccfe7b@nixpkgs.nixlore.dev>
References: <428283@nixpkgs.nixlore.dev> <428283.patch.5a6811ccfe7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428283#discussion_r2251824579
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/feishin/package.nix b/pkgs/by-name/fe/feishin/package.nix
> @@ -143,17 +125,18 @@ buildNpmPackage {
> [...]
>      homepage = "https://github.com/jeffvli/feishin";
>      changelog = "https://github.com/jeffvli/feishin/releases/tag/v${version}";
> -    sourceProvenance = with lib.sourceTypes; [ fromSource ];
> -    license = lib.licenses.gpl3Plus;
> -    platforms = lib.platforms.unix;
> +    sourceProvenance = with sourceTypes; [ fromSource ];
> +    license = licenses.gpl3Plus;
> +    platforms = platforms.unix;

```suggestion
    sourceProvenance = with lib.sourceTypes; [ fromSource ];
    license = lib.licenses.gpl3Plus;
    platforms = lib.platforms.unix;
```
