From: "Myzel394" <Myzel394@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deck-app: init at 1.4.5
Date: Sun, 12 Apr 2026 13:41:19 +0000
Message-ID: <505988.rc3069535038@nixpkgs.nixlore.dev>
In-Reply-To: <505988.rc3069521465@nixpkgs.nixlore.dev>
References: <505988@nixpkgs.nixlore.dev> <505988.rc3069521465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505988#discussion_r3069535038
X-GitHub-Login: Myzel394
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deck-app/package.nix b/pkgs/by-name/de/deck-app/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    cp -r *.app $out/Applications
> +
> +    runHook postInstall
> +  '';
> +
> +  dontBuild = true;
> +  dontFixup = true;
> +

Thanks for the hint!
