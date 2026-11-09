From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/filesender: re-introduce
Date: Mon, 09 Nov 2026 07:46:56 +0000
Message-ID: <583660.rc4510435203@nixpkgs.nixlore.dev>
In-Reply-To: <583660.patch.087cab06779a@nixpkgs.nixlore.dev>
References: <583660@nixpkgs.nixlore.dev> <583660.patch.087cab06779a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583660#discussion_r4510435203
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/filesender.nix b/nixos/modules/services/web-apps/filesender.nix
> @@ -239,5 +248,12 @@ in
>        createHome = true;
>        isSystemUser = true;
>      };
> +
> +    systemd.tmpfiles.rules = [

I suggest using `systemd.tmpfiles.settings`.
