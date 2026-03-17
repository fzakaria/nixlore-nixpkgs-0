From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.gtfs-realtime: init at 0.3.2
Date: Tue, 17 Mar 2026 13:51:21 +0000
Message-ID: <498348.rc2946927696@nixpkgs.nixlore.dev>
In-Reply-To: <498348.rc2946208375@nixpkgs.nixlore.dev>
References: <498348@nixpkgs.nixlore.dev> <498348.rc2946208375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498348#discussion_r2946927696
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/gtfs-realtime/package.nix b/pkgs/servers/home-assistant/custom-components/gtfs-realtime/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  ];
> +
> +  disabledTests = [
> +    # upstream snapshot is stale
> +    "test_diagnostics"
> +  ];
> +
> +  ignoreVersionRequirement = [ "gtfs_station_stop" ];

Yeah, and that kinda makes me think we need to check for API changes between these versions.
