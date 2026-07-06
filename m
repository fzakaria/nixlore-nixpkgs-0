From: "filiptronicek" <filiptronicek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ona-cli: init at 20260522.11804.0
Date: Mon, 06 Jul 2026 11:16:47 +0000
Message-ID: <529948.rc3528405223@nixpkgs.nixlore.dev>
In-Reply-To: <529948.rc3383126867@nixpkgs.nixlore.dev>
References: <529948@nixpkgs.nixlore.dev> <529948.rc3383126867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529948#discussion_r3528405223
X-GitHub-Login: filiptronicek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/ona-cli/package.nix b/pkgs/by-name/on/ona-cli/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm755 $src $out/bin/ona
> +
> +    runHook postInstall
> +  '';
> +

Friendly ping @RossSmyth
