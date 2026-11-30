From: "ljxfstorm" <ljxfstorm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tsshd: 0.1.9 -> 0.1.11
Date: Mon, 30 Nov 2026 09:37:04 +0000
Message-ID: <594923.rc4737253771@nixpkgs.nixlore.dev>
In-Reply-To: <594923.patch.0e031df9c6ff@nixpkgs.nixlore.dev>
References: <594923@nixpkgs.nixlore.dev> <594923.patch.0e031df9c6ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594923#discussion_r4737253771
X-GitHub-Login: ljxfstorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ts/tsshd/package.nix b/pkgs/by-name/ts/tsshd/package.nix
> @@ -2,56 +2,52 @@
> [...]
>    meta = {
> -    description = "Server for `trzsz-ssh`(`tssh`) that supports connection migration for roaming";
> -    homepage = "https://github.com/trzsz/tsshd";
> +    description = "UDP-based SSH server for the trzsz-ssh (tssh) client with seamless roaming and auto-reconnect";
> +    homepage = "https://trzsz.github.io/tsshd";
>      changelog = "https://github.com/trzsz/tsshd/releases/tag/${finalAttrs.src.tag}";
>      license = lib.licenses.mit;
>      maintainers = with lib.maintainers; [ ljxfstorm ];

You can make a separate commit adding yourself to `maintainer-list.nix` (https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md).
Then add your ID here.
