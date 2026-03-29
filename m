From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sabnzbd: ensure config file exists initially
Date: Sun, 29 Mar 2026 10:11:11 +0000
Message-ID: <504535.rc3005982519@nixpkgs.nixlore.dev>
In-Reply-To: <504535.rc3005718551@nixpkgs.nixlore.dev>
References: <504535@nixpkgs.nixlore.dev> <504535.rc3005718551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504535#discussion_r3005982519
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -570,7 +570,7 @@ in
>        lambdabot = 191;
>        asterisk = 192;
>        plex = 193;
> -      #sabnzbd = 194; # dropped in 25.11
> +      #sabnzbd = 194; # dropped in 26.05

@r-vdp: If you review the git commits it's explained.
