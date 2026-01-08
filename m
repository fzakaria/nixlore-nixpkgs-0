From: "JollyDevelopment" <JollyDevelopment@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tribler: init module
Date: Thu, 08 Jan 2026 14:23:24 +0000
Message-ID: <472113.rc2672561669@nixpkgs.nixlore.dev>
In-Reply-To: <472113.rc2669802668@nixpkgs.nixlore.dev>
References: <472113@nixpkgs.nixlore.dev> <472113.rc2669802668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472113#discussion_r2672561669
X-GitHub-Login: JollyDevelopment
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/tribler.nix b/nixos/modules/services/web-apps/tribler.nix
> @@ -0,0 +1,115 @@
> [...]
> +
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      environment = {
> +        APPDATA = cfg.dataDir;
> +        CORE_API_PORT = "${toString cfg.port}";
> +        CORE_API_KEY = "${cfg.apiKey}";

updated
