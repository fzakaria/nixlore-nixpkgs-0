From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] music-assistant: 2.7.11 -> 2.8.4
Date: Wed, 08 Apr 2026 15:23:56 +0000
Message-ID: <503933.rc3052389746@nixpkgs.nixlore.dev>
In-Reply-To: <503933.rc3034074397@nixpkgs.nixlore.dev>
References: <503933@nixpkgs.nixlore.dev> <503933.rc3034074397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503933#discussion_r3052389746
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/music-assistant.nix b/nixos/modules/services/audio/music-assistant.nix
> @@ -97,6 +100,7 @@ in
>  
>      services.avahi = lib.mkIf (lib.elem "airplay_receiver" cfg.providers) {
>        enable = true;
> +      openFirewall = lib.mkIf cfg.openFirewall true;

If you have an improvement idea please let me know :)
