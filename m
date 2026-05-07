From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.cable_modem_monitor: init at 3.14.0-beta.6
Date: Thu, 07 May 2026 16:45:07 +0000
Message-ID: <516330.rc3203157873@nixpkgs.nixlore.dev>
In-Reply-To: <516330.patch.456158dfbfa2@nixpkgs.nixlore.dev>
References: <516330@nixpkgs.nixlore.dev> <516330.patch.456158dfbfa2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516330#discussion_r3203157873
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/cable_modem_monitor/package.nix b/pkgs/servers/home-assistant/custom-components/cable_modem_monitor/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    hash = "sha256-plSW3moR5Uf2cDSxeX9EjlT7+tQf51zBk/4JsJ0pNl0=";
> +  };
> +
> +  dependencies = [
> +    solentlabs-cable-modem-monitor-catalog
> +    solentlabs-cable-modem-monitor-core
> +  ];
> +

Can we run the tests https://github.com/solentlabs/cable_modem_monitor/tree/main/tests ?
