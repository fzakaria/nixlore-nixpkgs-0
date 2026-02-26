From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildHomeAssistantComponent: reintroduce nativeCheckInputs
Date: Thu, 26 Feb 2026 15:01:49 +0000
Message-ID: <473565.rc2859537232@nixpkgs.nixlore.dev>
In-Reply-To: <473565.rc2647149151@nixpkgs.nixlore.dev>
References: <473565@nixpkgs.nixlore.dev> <473565.rc2647149151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473565#discussion_r2859537232
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/oref_alert/package.nix b/pkgs/servers/home-assistant/custom-components/oref_alert/package.nix
> @@ -13,13 +13,13 @@
>  buildHomeAssistantComponent rec {
>    owner = "amitfin";
>    domain = "oref_alert";
> -  version = "4.2.1";

@amitfin Could you do something about this? I would really like to use this component again.
