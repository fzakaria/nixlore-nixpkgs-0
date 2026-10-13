From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] programs.chromium: add nativeMessagingHosts.packages
Date: Tue, 13 Oct 2026 15:51:28 +0000
Message-ID: <569037.rc4260885500@nixpkgs.nixlore.dev>
In-Reply-To: <569037.patch.b4b59b23cee9@nixpkgs.nixlore.dev>
References: <569037@nixpkgs.nixlore.dev> <569037.patch.b4b59b23cee9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569037#discussion_r4260885500
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/chromium.nix b/nixos/modules/programs/chromium.nix
> @@ -8,13 +8,36 @@
> [...]
>      DefaultSearchProviderSuggestURL = cfg.defaultSearchProviderSuggestURL;
>      ExtensionInstallForcelist = cfg.extensions;
>    };
> +  nativeMessagingHostsPackages =
> +    cfg.nativeMessagingHosts.packages
> +    ++ lib.optionals cfg.enablePlasmaBrowserIntegration [
> +      cfg.plasmaBrowserIntegrationPackage
> +    ];

Please move this into config
