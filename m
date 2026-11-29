From: "cvengler" <cvengler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/routinator: Add support for reloading
Date: Sun, 29 Nov 2026 09:54:39 +0000
Message-ID: <545583.rc4730908297@nixpkgs.nixlore.dev>
In-Reply-To: <545583.rc4711824438@nixpkgs.nixlore.dev>
References: <545583@nixpkgs.nixlore.dev> <545583.rc4711824438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545583#discussion_r4730908297
X-GitHub-Login: cvengler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/routinator.nix b/nixos/modules/services/networking/routinator.nix
> @@ -137,26 +137,31 @@ in
>    };
>  
>    config = mkIf cfg.enable {
> +
> +    environment.etc."routinator/routinator.conf".source = settingsFormat.generate "routinator.conf" (

Done.
