From: "NateWright" <NateWright@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sanoid: write config to standard location
Date: Thu, 25 Jun 2026 21:38:14 +0000
Message-ID: <534756.rc3477843653@nixpkgs.nixlore.dev>
In-Reply-To: <534756.rc3465751520@nixpkgs.nixlore.dev>
References: <534756@nixpkgs.nixlore.dev> <534756.rc3465751520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534756#discussion_r3477843653
X-GitHub-Login: NateWright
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

I have removed the unnecessary variable
