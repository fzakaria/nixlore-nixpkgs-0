From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/music-assistant: disable MemoryDenyWriteExecute
Date: Sun, 24 May 2026 15:57:28 +0000
Message-ID: <523654.rc3294920003@nixpkgs.nixlore.dev>
In-Reply-To: <523654.patch.6b53fc13e37b@nixpkgs.nixlore.dev>
References: <523654@nixpkgs.nixlore.dev> <523654.patch.6b53fc13e37b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523654#discussion_r3294920003
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/music-assistant.nix b/nixos/modules/services/audio/music-assistant.nix
> @@ -155,7 +155,6 @@ in
>          CapabilityBoundingSet = [ "" ];
>          DevicePolicy = "closed";
>          LockPersonality = true;
> -        MemoryDenyWriteExecute = !useYTMusic;

We'd rather stay explicit over implicit.
