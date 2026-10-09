From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] music-assistant: 2.10.5 -> 2.10.6
Date: Fri, 09 Oct 2026 23:43:11 +0000
Message-ID: <572285.rc4235442408@nixpkgs.nixlore.dev>
In-Reply-To: <572285.patch.056ed1f14042@nixpkgs.nixlore.dev>
References: <572285@nixpkgs.nixlore.dev> <572285.patch.056ed1f14042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572285#discussion_r4235442408
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
> @@ -123,11 +123,6 @@ pythonPackages.buildPythonApplication (finalAttrs: {
>      # As providers must be configured through the nixos module, there is no gain
>      # if Music Assistant tries to enable some of them without the proper dependencies.
>      ./disable-default-provider.diff
> -
> -    # Fixes this warning on startup:
> -    #  On-device ML inference capability probe was inconclusive (exit code 1); assuming this CPU is capable
> -    # Music-Assistant's site-packages is injected via passthru.pythonPath, because $out cannot be used with replaceVars
> -    ./inherit-env-for-avx2-check.diff

Obsolete by github.com/NixOS/nixpkgs/pull/572285
