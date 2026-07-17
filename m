From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/services: fix reload/readiness bugs and add compliance coverage
Date: Fri, 17 Jul 2026 17:54:08 +0000
Message-ID: <540857.rc3605134340@nixpkgs.nixlore.dev>
In-Reply-To: <540857.patch.ae9994806ca9@nixpkgs.nixlore.dev>
References: <540857@nixpkgs.nixlore.dev> <540857.patch.ae9994806ca9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540857#discussion_r3605134340
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/testers/modular-service-compliance.nix b/pkgs/build-support/testers/modular-service-compliance.nix
> @@ -45,6 +45,11 @@ let
>            ];
>            warnings = [ "compliance child warning" ];
>          };
> +        # A sub-service exercising reload derivation from a reload signal.
> +        services.reloader = {

```suggestion
        services.reloadee = {
```
