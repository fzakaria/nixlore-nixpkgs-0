From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freshrss: 1.30.2 -> 1.31.0
Date: Tue, 24 Nov 2026 22:34:02 +0000
Message-ID: <577082.rc4687458467@nixpkgs.nixlore.dev>
In-Reply-To: <577082.patch.f461b3878b04@nixpkgs.nixlore.dev>
References: <577082@nixpkgs.nixlore.dev> <577082.patch.f461b3878b04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577082#discussion_r4687458467
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/freshrss/updater.nix b/nixos/tests/freshrss/updater.nix
> @@ -14,7 +14,7 @@ in
>        services.freshrss = {
>          enable = true;
>          baseUrl = "http://localhost";
> -        passwordFile = pkgs.writeText "password" "secret";
> +        passwordFile = pkgs.writeText "password" "secret123";

at least 7 characters
