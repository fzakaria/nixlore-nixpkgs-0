From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsysprof-capture: correct platforms
Date: Sun, 18 Oct 2026 08:57:26 +0000
Message-ID: <575492.rc4306425620@nixpkgs.nixlore.dev>
In-Reply-To: <575492.patch.4ffe34bab356@nixpkgs.nixlore.dev>
References: <575492@nixpkgs.nixlore.dev> <575492.patch.4ffe34bab356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575492#discussion_r4306425620
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/sysprof/capture.nix b/pkgs/by-name/sy/sysprof/capture.nix
> @@ -35,7 +35,7 @@ stdenv.mkDerivation {
>    meta = sysprof.meta // {
>      description = "Static library for Sysprof capture data generation";
>      license = lib.licenses.bsd2Patent;
> -    platforms = lib.platforms.all;
> +    platforms = lib.platforms.unix;

```suggestion
```

I guess we could also simply remove this line. `sysprof` already sets `platforms = lib.platforms.unix`.
