From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/home-assistant: migrate lovelace config to dashboards format
Date: Thu, 07 May 2026 08:52:09 +0000
Message-ID: <490587.rc3200128324@nixpkgs.nixlore.dev>
In-Reply-To: <490587.patch.8bd5215cad55@nixpkgs.nixlore.dev>
References: <490587@nixpkgs.nixlore.dev> <490587.patch.8bd5215cad55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490587#discussion_r3200128324
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
> @@ -521,8 +552,8 @@ in
>        type = types.nullOr types.path;
>        example = "/path/to/ui-lovelace.yaml";
>        description = ''
> -        Your {file}`ui-lovelace.yaml` managed as configuraton file.
> -        Setting this option will automatically set `lovelace.mode` to `yaml`.
> +        Your {file}`ui-lovelace.yaml` managed as configuration file.
> +        Setting this option will automatically configure a YAML-mode lovelace dashboard.

same as above
