From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/navidrome: Add administration wrapper
Date: Mon, 20 Jul 2026 13:40:07 +0000
Message-ID: <543621.rc3614700777@nixpkgs.nixlore.dev>
In-Reply-To: <543621.rc3614486357@nixpkgs.nixlore.dev>
References: <543621@nixpkgs.nixlore.dev> <543621.rc3614486357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543621#discussion_r3614700777
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/navidrome.nix b/nixos/modules/services/audio/navidrome.nix
> @@ -169,9 +216,7 @@ in
>            after = [ "network.target" ];
>            wantedBy = [ "multi-user.target" ];
>            serviceConfig = {
> -            ExecStart = ''

Main reason I'd like to use it in the service is to make sure that they stay in sync. But since it's just the settings file it's not that big of a deal TBH
