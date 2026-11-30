From: "ljxfstorm" <ljxfstorm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tsshd: 0.1.9 -> 0.1.11
Date: Mon, 30 Nov 2026 07:28:14 +0000
Message-ID: <594923.rc4736087410@nixpkgs.nixlore.dev>
In-Reply-To: <594923.patch.0e031df9c6ff@nixpkgs.nixlore.dev>
References: <594923@nixpkgs.nixlore.dev> <594923.patch.0e031df9c6ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594923#discussion_r4736087410
X-GitHub-Login: ljxfstorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ts/tsshd/package.nix b/pkgs/by-name/ts/tsshd/package.nix
> @@ -2,56 +2,47 @@
> [...]
>    ];
>  
>    passthru.updateScript = nix-update-script { };
>  
>    meta = {
> -    description = "Server for `trzsz-ssh`(`tssh`) that supports connection migration for roaming";
> -    homepage = "https://github.com/trzsz/tsshd";
> +    description = "UDP-based SSH server with seamless roaming and auto-reconnect";

Could we keep the reference to `trzsz-ssh` (`tssh`) so users can identify the companion client?
