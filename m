From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] stalwart-mail: rename to stalwart; nixos/stalwart-mail: move to stalwart
Date: Tue, 20 Jan 2026 22:54:57 +0000
Message-ID: <481815.rc2710358451@nixpkgs.nixlore.dev>
In-Reply-To: <481815.rc2710223058@nixpkgs.nixlore.dev>
References: <481815@nixpkgs.nixlore.dev> <481815.rc2710223058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481815#discussion_r2710358451
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/stalwart.nix b/nixos/modules/services/mail/stalwart.nix
> @@ -190,12 +195,12 @@ in
>            ReadWritePaths = [
>              cfg.dataDir
>            ];
> -          CacheDirectory = "stalwart-mail";
> -          StateDirectory = "stalwart-mail";
> +          CacheDirectory = "stalwart";
> +          StateDirectory = "stalwart";

Actually, yeah, because of file permissions the user and group should also probably be controlled by `stateVersion`
