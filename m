From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/influxdb: rename default config section: cluster -> coordinator; nixos/tests/influxdb: add timeouts to ensure quick fail
Date: Sun, 19 Apr 2026 15:28:01 +0000
Message-ID: <481350.rc3107055236@nixpkgs.nixlore.dev>
In-Reply-To: <481350.patch.33a06a6ff32b@nixpkgs.nixlore.dev>
References: <481350@nixpkgs.nixlore.dev> <481350.patch.33a06a6ff32b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481350#discussion_r3107055236
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/influxdb.nix b/nixos/modules/services/databases/influxdb.nix
> @@ -157,6 +156,13 @@ in
>  
>    config = lib.mkIf config.services.influxdb.enable {
>  
> +    assertions = [

Renamings are usually only warnings
