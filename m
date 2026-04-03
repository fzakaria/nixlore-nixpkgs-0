From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] music-assistant: 2.7.11 -> 2.8.4
Date: Fri, 03 Apr 2026 19:22:03 +0000
Message-ID: <503933.rc3034074397@nixpkgs.nixlore.dev>
In-Reply-To: <503933.patch.a783b32e0738@nixpkgs.nixlore.dev>
References: <503933@nixpkgs.nixlore.dev> <503933.patch.a783b32e0738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503933#discussion_r3034074397
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/music-assistant.nix b/nixos/modules/services/audio/music-assistant.nix
> @@ -97,6 +100,7 @@ in
>  
>      services.avahi = lib.mkIf (lib.elem "airplay_receiver" cfg.providers) {
>        enable = true;
> +      openFirewall = lib.mkIf cfg.openFirewall true;

Still not a fan of `services.music-assistant.openFirewall` but whatever.
