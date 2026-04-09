From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubiswitch: init at 0.18
Date: Thu, 09 Apr 2026 11:18:44 +0000
Message-ID: <500994.rc3057398459@nixpkgs.nixlore.dev>
In-Reply-To: <500994.rc2954186598@nixpkgs.nixlore.dev>
References: <500994@nixpkgs.nixlore.dev> <500994.rc2954186598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500994#discussion_r3057398459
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

Yea, I think this shouldn't block the package from moving forward. The change was more meant as a suggestion but if there isn't really a clear path to implementing it, don't worry about it :+1:
