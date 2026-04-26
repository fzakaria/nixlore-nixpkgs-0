From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shadps4: 0.13.0 -> 0.15.0, shadps4-qtlauncher: init at 224
Date: Sun, 26 Apr 2026 23:47:13 +0000
Message-ID: <474696.rc3144367590@nixpkgs.nixlore.dev>
In-Reply-To: <474696.rc3143625712@nixpkgs.nixlore.dev>
References: <474696@nixpkgs.nixlore.dev> <474696.rc3143625712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474696#discussion_r3144367590
X-GitHub-Login: ryand56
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

I just changed the binary name back.
