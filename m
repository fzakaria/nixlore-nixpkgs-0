From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sanoid: write config to standard location
Date: Wed, 24 Jun 2026 08:46:22 +0000
Message-ID: <534756.rc3465751520@nixpkgs.nixlore.dev>
In-Reply-To: <534756.patch.8f0f15a2cd38@nixpkgs.nixlore.dev>
References: <534756@nixpkgs.nixlore.dev> <534756.patch.8f0f15a2cd38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534756#discussion_r3465751520
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/sanoid.nix b/nixos/modules/services/backup/sanoid.nix
> @@ -167,6 +167,8 @@ let
>      in
>      lib.generators.toINI { inherit mkKeyValue; } cfg.settings;
>  
> +  etcConfigFile = "sanoid/sanoid.conf";
> +

I we only use this once, we don't need to put it on a variable.
