From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netvisor: init at 0.11.1
Date: Wed, 26 Nov 2025 01:09:12 +0000
Message-ID: <460039.rc2562291386@nixpkgs.nixlore.dev>
In-Reply-To: <460039.rc2558068765@nixpkgs.nixlore.dev>
References: <460039@nixpkgs.nixlore.dev> <460039.rc2558068765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460039#discussion_r2562291386
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/netvisor.nix b/nixos/modules/services/monitoring/netvisor.nix
> @@ -0,0 +1,334 @@
> [...]
> +      server-target = cfg.daemon.serverTarget;
> +      server-port = cfg.daemon.serverPort;
> +      bind-address = cfg.daemon.bindAddress;
> +      daemon-port = cfg.daemon.port;
> +      name = cfg.daemon.name;
> +      heartbeat-interval = cfg.daemon.heartbeatInterval;
> +      concurrent-scans = cfg.daemon.concurrentScans;
> +      log-level = cfg.daemon.logLevel;

I sadly packaged it for version `0.0.9` and forgot to subscribe to new releases. Helpful docs
