From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] oxwm: init at 0.9.0
Date: Thu, 04 Dec 2025 20:24:35 +0000
Message-ID: <467382.rc2590463796@nixpkgs.nixlore.dev>
In-Reply-To: <467382.patch.53089a1e715e@nixpkgs.nixlore.dev>
References: <467382@nixpkgs.nixlore.dev> <467382.patch.53089a1e715e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467382#discussion_r2590463796
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ox/oxwm/package.nix b/pkgs/by-name/ox/oxwm/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  postInstall = ''
> +    install -Dm644 resources/oxwm.desktop -t $out/share/xsessions
> +    install -Dm644 resources/oxwm.1 -t $out/share/man/man1
> +    install -Dm644 templates/oxwm.lua -t $out/share/oxwm
> +  '';
> +
> +  passthru.providedSessions = [ "oxwm" ];
> +

add a `versionCheckHook` if applicable
