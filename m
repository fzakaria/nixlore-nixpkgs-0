From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beamPackages.webdriver: remove
Date: Wed, 29 Jul 2026 15:27:31 +0000
Message-ID: <547081.rc3675752310@nixpkgs.nixlore.dev>
In-Reply-To: <547081.patch.249b6da60a4f@nixpkgs.nixlore.dev>
References: <547081@nixpkgs.nixlore.dev> <547081.patch.249b6da60a4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547081#discussion_r3675752310
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/default.nix b/pkgs/development/beam-modules/default.nix
> @@ -99,6 +99,10 @@ let
>          rebar3CompileHook
>          rebarDevendorPatchHook
>          ;
> +
> +    }
> +    // lib.optionalAttrs config.allowAliases {
> +      webdriver = throw "'beamPackages.webdriver' has been removed."; # added 2026-07-29

```suggestion
      webdriver = throw "'beamPackages.webdriver' has been removed as it is unmaintained upstream."; # added 2026-07-29
```
