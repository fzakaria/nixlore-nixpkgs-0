From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubiswitch: init at 0.18
Date: Wed, 18 Mar 2026 15:13:38 +0000
Message-ID: <500994.rc2954186598@nixpkgs.nixlore.dev>
In-Reply-To: <500994.patch.979150fce920@nixpkgs.nixlore.dev>
References: <500994@nixpkgs.nixlore.dev> <500994.patch.979150fce920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500994#discussion_r2954186598
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yu/yubiswitch/package.nix b/pkgs/by-name/yu/yubiswitch/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +    mkdir -p "$out/Applications"
> +    cp -R *.app "$out/Applications"
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {

I can't test changes on darwin but this package is probably required to have `meta.mainProgram` set (see https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes).
