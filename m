From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.gtfs-realtime: init at 0.3.2
Date: Tue, 17 Mar 2026 11:44:40 +0000
Message-ID: <498348.rc2946204011@nixpkgs.nixlore.dev>
In-Reply-To: <498348.patch.e154d105616a@nixpkgs.nixlore.dev>
References: <498348@nixpkgs.nixlore.dev> <498348.patch.e154d105616a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498348#discussion_r2946204011
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gtfs-station-stop/default.nix b/pkgs/development/python-modules/gtfs-station-stop/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    pytestCheckHook
> +    python-dotenv
> +    syrupy
> +  ];
> +
> +  pythonImportsCheck = [ "gtfs_station_stop" ];
> +
> +  meta = {

add meta.changelog
