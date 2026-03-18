From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubiswitch: init at 0.18
Date: Wed, 18 Mar 2026 21:10:25 +0000
Message-ID: <500994.rc2956275479@nixpkgs.nixlore.dev>
In-Reply-To: <500994.rc2954186598@nixpkgs.nixlore.dev>
References: <500994@nixpkgs.nixlore.dev> <500994.rc2954186598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500994#discussion_r2956275479
X-GitHub-Login: sheeeng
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

Hmm.

> meta.mainProgram must be set to the name of the executable which facilitates the primary function or purpose of the package, if there is such an executable in $bin/bin/ (or $out/bin/, if there is no "bin" output).

https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes
