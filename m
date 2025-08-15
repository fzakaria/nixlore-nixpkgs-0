From: "nukdokplex" <nukdokplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/greetd: avoid systemd boot messages interrupt greetd
Date: Fri, 15 Aug 2025 16:07:58 +0000
Message-ID: <433962.rc2279390711@nixpkgs.nixlore.dev>
In-Reply-To: <433962.patch.1ee66ce836d4@nixpkgs.nixlore.dev>
References: <433962@nixpkgs.nixlore.dev> <433962.patch.1ee66ce836d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433962#discussion_r2279390711
X-GitHub-Login: nukdokplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/greetd.nix b/nixos/modules/services/display-managers/greetd.nix
> @@ -59,6 +59,16 @@ in
>          because every greetd restart will trigger the autologin again.
>        '';
>      };
> +
> +    isTUI = lib.mkOption {

maybe it would be better to change option's name to `usesTextGreeter`?
