From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/navidrome: Add administration wrapper
Date: Mon, 20 Jul 2026 13:46:34 +0000
Message-ID: <543621.rc3614744312@nixpkgs.nixlore.dev>
In-Reply-To: <543621.rc3614486357@nixpkgs.nixlore.dev>
References: <543621@nixpkgs.nixlore.dev> <543621.rc3614486357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543621#discussion_r3614744312
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/navidrome.nix b/nixos/modules/services/audio/navidrome.nix
> @@ -169,9 +216,7 @@ in
>            after = [ "network.target" ];
>            wantedBy = [ "multi-user.target" ];
>            serviceConfig = {
> -            ExecStart = ''

Up to you, I sometimes check the config file but I can unwrap the executable to do so when I need if you're worried about it, seems pretty unlikely the cli is going to change since everything is an env var or config file key.
