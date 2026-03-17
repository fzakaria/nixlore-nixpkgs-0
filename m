From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.gtfs-realtime: init at 0.3.2
Date: Tue, 17 Mar 2026 14:19:32 +0000
Message-ID: <498348.rc2947126517@nixpkgs.nixlore.dev>
In-Reply-To: <498348.rc2946208375@nixpkgs.nixlore.dev>
References: <498348@nixpkgs.nixlore.dev> <498348.rc2946208375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498348#discussion_r2947126517
X-GitHub-Login: stepbrobd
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

from a quick glance i think the newer version should be backward compatible https://github.com/bcpearce/gtfs-station-stop/compare/0.11.1...0.11.7

tho i've not ran this on my real instance just yet
