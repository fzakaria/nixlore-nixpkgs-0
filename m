From: "Necoro" <Necoro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/borgbackup: Add option `randomizedOffset`
Date: Sat, 14 Mar 2026 21:19:40 +0000
Message-ID: <478737.rc2935841248@nixpkgs.nixlore.dev>
In-Reply-To: <478737.rc2935817583@nixpkgs.nixlore.dev>
References: <478737@nixpkgs.nixlore.dev> <478737.rc2935817583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478737#discussion_r2935841248
X-GitHub-Login: Necoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -500,6 +501,20 @@ in
>                '';
>              };
>  
> +            randomizedOffset = lib.mkOption {

Nope. As laid out in my comment, `randomizedOffset` was chose explicitly over `randomizedDelaySec`
