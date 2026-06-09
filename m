From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ha-garmin: 0.1.25 -> 0.1.26
Date: Tue, 09 Jun 2026 07:04:45 +0000
Message-ID: <529672.rc3378559157@nixpkgs.nixlore.dev>
In-Reply-To: <529672.patch.ea789603512c@nixpkgs.nixlore.dev>
References: <529672@nixpkgs.nixlore.dev> <529672.patch.ea789603512c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529672#discussion_r3378559157
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/garmin_connect/package.nix b/pkgs/servers/home-assistant/custom-components/garmin_connect/package.nix
> @@ -21,6 +21,8 @@ buildHomeAssistantComponent rec {
>      ha-garmin
>    ];
>  
> +  ignoreVersionRequirement = [ "ha-garmin" ];
> +
>    meta = {

I would really fancy a comment here why this is set. Could you please add one?
