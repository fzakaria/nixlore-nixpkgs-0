From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noise-repellent: 0.2.0 -> 0.3.2
Date: Sun, 16 Aug 2026 02:08:23 +0000
Message-ID: <553138.rc3790734439@nixpkgs.nixlore.dev>
In-Reply-To: <553138.patch.d1b134401de7@nixpkgs.nixlore.dev>
References: <553138@nixpkgs.nixlore.dev> <553138.patch.d1b134401de7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553138#discussion_r3790734439
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libspecbleach/package.nix b/pkgs/by-name/li/libspecbleach/package.nix
> @@ -2,36 +2,39 @@
> [...]
>    ];
>  
>    meta = {
>      description = "C library for audio noise reduction";
>      homepage = "https://github.com/lucianodato/libspecbleach";
> -    license = lib.licenses.lgpl2;
> +    changelog = "https://github.com/lucianodato/libspecbleach/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.lgpl3Only;

```suggestion
    license = lib.licenses.lgpl2Plus;
```
see upstream readme and LICENSE file
