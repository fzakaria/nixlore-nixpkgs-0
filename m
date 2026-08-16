From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noise-repellent: 0.2.0 -> 0.3.2
Date: Sun, 16 Aug 2026 02:11:25 +0000
Message-ID: <553138.rc3790738555@nixpkgs.nixlore.dev>
In-Reply-To: <553138.patch.d1b134401de7@nixpkgs.nixlore.dev>
References: <553138@nixpkgs.nixlore.dev> <553138.patch.d1b134401de7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553138#discussion_r3790738555
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noise-repellent/package.nix b/pkgs/by-name/no/noise-repellent/package.nix
> @@ -2,47 +2,77 @@
> [...]
> +
>    meta = {
> -    description = "LV2 plugin for broadband noise reduction";
> +    description = "Audio plugin for broadband noise reduction (LV2, VST3)";
>      homepage = "https://github.com/lucianodato/noise-repellent";
>      changelog = "https://github.com/lucianodato/noise-repellent/releases/tag/v${finalAttrs.version}";
> -    license = lib.licenses.gpl3;
> +    license = lib.licenses.gpl3Only;

```suggestion
    license = lib.licenses.gpl3Plus;
```

this is GPL-3.0-or-later according to the upstream readme
