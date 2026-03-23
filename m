From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbittorrent: add password file option to webui
Date: Mon, 23 Mar 2026 13:55:11 +0000
Message-ID: <501463.rc2975197570@nixpkgs.nixlore.dev>
In-Reply-To: <501463.patch.be20a428b830@nixpkgs.nixlore.dev>
References: <501463@nixpkgs.nixlore.dev> <501463.patch.be20a428b830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501463#discussion_r2975197570
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/qbittorrent.nix b/nixos/tests/qbittorrent.nix
> @@ -189,5 +201,27 @@
>        with subtest("changes in serverConfig are applied correctly"):
>            declarative.succeed("${serverConfigChange}/bin/switch-to-configuration test")
>            test_webui(declarative, 7171)
> +
> +
> +      # Password file tests
> +
> +      passwordFile.start()

Is it possible to reuse the "declarative" or "simple" VM for this?
