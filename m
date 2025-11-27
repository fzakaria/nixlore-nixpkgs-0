From: "9R" <9R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.epex_spot: 3.0.0 -> 3.1.0-dev-3
Date: Thu, 27 Nov 2025 11:48:04 +0000
Message-ID: <465556.rc2568274517@nixpkgs.nixlore.dev>
In-Reply-To: <465556.patch.d67967882b59@nixpkgs.nixlore.dev>
References: <465556@nixpkgs.nixlore.dev> <465556.patch.d67967882b59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465556#discussion_r2568274517
X-GitHub-Login: 9R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/epex_spot/package.nix b/pkgs/servers/home-assistant/custom-components/epex_spot/package.nix
> @@ -8,13 +8,13 @@
>  buildHomeAssistantComponent rec {
>    owner = "mampfes";
>    domain = "epex_spot";
> -  version = "3.0.0";
> +  version = "3.1.0-dev-3";

This is a development pre-release. Lets wait for official 3.1.0 full release before updating the package.
