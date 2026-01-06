From: "shikanime" <shikanime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sapling: 0.2.20240718-145624+f4e9df48 -> 0.2.20250521-115337+25ed6ac4
Date: Tue, 06 Jan 2026 02:47:20 +0000
Message-ID: <459586.rc2663399755@nixpkgs.nixlore.dev>
In-Reply-To: <459586.rc2650940637@nixpkgs.nixlore.dev>
References: <459586@nixpkgs.nixlore.dev> <459586.rc2650940637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459586#discussion_r2663399755
X-GitHub-Login: shikanime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sapling/package.nix b/pkgs/by-name/sa/sapling/package.nix
> @@ -162,26 +159,29 @@ python311Packages.buildPythonApplication {
> [...]
>    doCheck = true;
> +
>    installCheckPhase = ''
> -    echo -n "testing sapling version; should be \"$SAPLING_VERSION\"... "
> -    $out/bin/sl version | grep -qw "$SAPLING_VERSION"
> -    echo "OK!"
> +    TERM=dumb $out/bin/sl version
>    '';

Probably, never used this hook, gonna checks.
