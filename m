From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cosmic-greeter: allow use with other WM/DE
Date: Fri, 08 Aug 2025 12:28:33 +0000
Message-ID: <428803.rc2262844023@nixpkgs.nixlore.dev>
In-Reply-To: <428803.patch.f4d06754ed08@nixpkgs.nixlore.dev>
References: <428803@nixpkgs.nixlore.dev> <428803.patch.f4d06754ed08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428803#discussion_r2262844023
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/cosmic-greeter.nix b/nixos/modules/services/display-managers/cosmic-greeter.nix
> @@ -12,6 +12,7 @@
>  
>  let
>    cfg = config.services.displayManager.cosmic-greeter;
> +  cfgCosmic = config.services.desktopManager.cosmic;

CI Manual job is failing for some reason here?
