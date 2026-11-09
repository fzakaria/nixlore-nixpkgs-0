From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/filesender: re-introduce
Date: Mon, 09 Nov 2026 08:03:29 +0000
Message-ID: <583660.rc4510561181@nixpkgs.nixlore.dev>
In-Reply-To: <583660.rc4510435203@nixpkgs.nixlore.dev>
References: <583660@nixpkgs.nixlore.dev> <583660.rc4510435203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583660#discussion_r4510561181
X-GitHub-Login: eljamm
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

There is no difference. It's mostly just style preference.
