From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/i2pd: fix config check for yggdrasil-only setups
Date: Sat, 22 Aug 2026 17:38:03 +0000
Message-ID: <554625.rc3836613585@nixpkgs.nixlore.dev>
In-Reply-To: <554625.patch.9e8b1e204a9c@nixpkgs.nixlore.dev>
References: <554625@nixpkgs.nixlore.dev> <554625.patch.9e8b1e204a9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554625#discussion_r3836613585
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/i2pd.nix b/nixos/modules/services/networking/i2pd.nix
> @@ -457,10 +462,6 @@ in
>              conf="${i2pdCheckedConfig.conf}"
>              tunconf="${i2pdCheckedConfig.tunconf}"
>  
> -            # Disable connectivity, in case build sandbox is disabled

This does not re-enable port binding again, right?
