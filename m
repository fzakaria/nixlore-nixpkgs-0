From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nemorosa: init service
Date: Mon, 05 Jan 2026 10:58:43 +0000
Message-ID: <462968.rc2661103783@nixpkgs.nixlore.dev>
In-Reply-To: <462968.rc2659974423@nixpkgs.nixlore.dev>
References: <462968@nixpkgs.nixlore.dev> <462968.rc2659974423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462968#discussion_r2661103783
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/nemorosa.nix b/nixos/modules/services/torrent/nemorosa.nix
> @@ -0,0 +1,228 @@
> [...]
> +    port
> +    str
> +    submodule
> +    ;
> +
> +  settingsFormat = pkgs.formats.yaml { };
> +  # YAML is a JSON superset
> +  configPath = "${cfg.configDir}/config.json";

nemorosa expects a yaml file. Changed this to `config.yaml` and kept the comment.
