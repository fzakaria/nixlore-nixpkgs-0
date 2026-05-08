From: "ssnoer" <ssnoer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fcitx5-sitelen-pona: init at 1.1.0
Date: Fri, 08 May 2026 05:17:38 +0000
Message-ID: <513522.rc3206432170@nixpkgs.nixlore.dev>
In-Reply-To: <513522.rc3205291871@nixpkgs.nixlore.dev>
References: <513522@nixpkgs.nixlore.dev> <513522.rc3205291871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513522#discussion_r3206432170
X-GitHub-Login: ssnoer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fc/fcitx5-sitelen-pona/package.nix b/pkgs/by-name/fc/fcitx5-sitelen-pona/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/share/fcitx5/inputmethod
> +    mkdir -p $out/share/fcitx5/punctuation
> +    mkdir -p $out/share/fcitx5/table

Learned something new about bash today. Thanks!
