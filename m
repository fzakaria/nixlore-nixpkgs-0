From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.cable_modem_monitor: init at 3.14.0-beta.6
Date: Thu, 07 May 2026 16:45:28 +0000
Message-ID: <516330.rc3203159977@nixpkgs.nixlore.dev>
In-Reply-To: <516330@nixpkgs.nixlore.dev>
References: <516330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516330#discussion_r3203159977
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/solentlabs-cable-modem-monitor-core/default.nix b/pkgs/development/python-modules/solentlabs-cable-modem-monitor-core/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  dependencies = [
> +    beautifulsoup4
> +    defusedxml
> +    pydantic
> +    pyyaml
> +    requests
> +  ];
> +

can we run the tests https://github.com/solentlabs/cable_modem_monitor/tree/main/packages/cable_modem_monitor_core/tests ?
