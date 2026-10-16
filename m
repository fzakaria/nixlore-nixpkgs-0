From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] multi-scrobbler: 0.16.5 -> 0.20.3, new maintainer
Date: Fri, 16 Oct 2026 15:20:15 +0000
Message-ID: <574753.rc4296241159@nixpkgs.nixlore.dev>
In-Reply-To: <574753.patch.86283bf50a14@nixpkgs.nixlore.dev>
References: <574753@nixpkgs.nixlore.dev> <574753.patch.86283bf50a14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574753#discussion_r4296241159
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/multi-scrobbler/package.nix b/pkgs/by-name/mu/multi-scrobbler/package.nix
> @@ -70,7 +70,7 @@ buildNpmPackage (finalAttrs: {
>      homepage = "https://github.com/FoxxMD/multi-scrobbler";
>      changelog = "https://github.com/FoxxMD/multi-scrobbler/releases/tag/${finalAttrs.version}";
>      license = lib.licenses.mit;
> -    maintainers = with lib.maintainers; [ philocalyst ];
> +    maintainers = with lib.maintainers; [ philocalyst RustyNova ];

```suggestion
    maintainers = with lib.maintainers; [
      philocalyst
      RustyNova
    ];
```
This is probably why the lint check is failing.
