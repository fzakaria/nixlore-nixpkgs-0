From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/{cron,fcron}: init
Date: Fri, 25 Sep 2026 16:04:27 +0000
Message-ID: <563183.rc4106344622@nixpkgs.nixlore.dev>
In-Reply-To: <563183.patch.5d9a2d61b3ea@nixpkgs.nixlore.dev>
References: <563183@nixpkgs.nixlore.dev> <563183.patch.5d9a2d61b3ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563183#discussion_r4106344622
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fc/fcron/package.nix b/pkgs/by-name/fc/fcron/package.nix
> @@ -12,6 +12,7 @@
>    sendmailProgram ?
>      if lib.meta.availableOn stdenv.hostPlatform busybox then "${busybox}/sbin/sendmail" else null,
>    editorProgram ? if lib.meta.availableOn stdenv.hostPlatform vim then "${vim}/bin/vi" else null,
> +  nixosTests,

nit: could you put this above `sendmailProgram`? We usually have the commonly-overrided attributes at the bottom.
