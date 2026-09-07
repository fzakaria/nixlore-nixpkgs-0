From: "nanoyaki" <nanoyaki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] suwayomi-server: refactor + 2.1.1867 -> 2.4.2373; suwayomi-webui: init at 20260929.01
Date: Mon, 07 Sep 2026 00:59:25 +0000
Message-ID: <560397.rc3945859935@nixpkgs.nixlore.dev>
In-Reply-To: <560397.rc3942799360@nixpkgs.nixlore.dev>
References: <560397@nixpkgs.nixlore.dev> <560397.rc3942799360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560397#discussion_r3945859935
X-GitHub-Login: nanoyaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/suwayomi-webui/package.nix b/pkgs/by-name/su/suwayomi-webui/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    cp -a build $out
> +
> +    runHook postInstall
> +  '';

This sounds like a good solution since we disable web ui downloads anyway.
