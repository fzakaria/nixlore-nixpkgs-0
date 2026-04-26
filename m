From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shadps4: 0.13.0 -> 0.15.0, shadps4-qtlauncher: init at 224
Date: Sun, 26 Apr 2026 14:29:25 +0000
Message-ID: <474696.rc3143625712@nixpkgs.nixlore.dev>
In-Reply-To: <474696.r4177020797@nixpkgs.nixlore.dev>
References: <474696@nixpkgs.nixlore.dev> <474696.r4177020797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474696#discussion_r3143625712
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shadps4-qt/package.nix b/pkgs/by-name/sh/shadps4-qt/package.nix
> @@ -0,0 +1,123 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  fixupPhase = ''
> +    runHook preFixup
> +
> +    substituteInPlace $out/share/applications/net.shadps4.shadps4-qtlauncher.desktop \
> +      --replace-fail 'Exec=shadPS4QtLauncher' 'Exec=shadps4-qt'

Why do we change the official binary name?
