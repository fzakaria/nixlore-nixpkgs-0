From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mailman: add package option
Date: Sat, 13 Sep 2025 01:00:49 +0000
Message-ID: <427455.rc2345713172@nixpkgs.nixlore.dev>
In-Reply-To: <427455.rc2321400376@nixpkgs.nixlore.dev>
References: <427455@nixpkgs.nixlore.dev> <427455.rc2321400376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427455#discussion_r2345713172
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/mailman.nix b/nixos/modules/services/mail/mailman.nix
> @@ -99,9 +99,6 @@ in
>        stored in the world-readable Nix store.  To continue using
>        Hyperkitty, you must set services.mailman.hyperkitty.enable = true.
>      '')
> -    (lib.mkRemovedOptionModule [ "services" "mailman" "package" ] ''
> -      Didn't have an effect for several years.
> -    '')

Forgot to bring it back after we renamed the option.
