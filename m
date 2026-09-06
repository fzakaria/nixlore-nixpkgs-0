From: "RatCornu" <RatCornu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] suwayomi-server: refactor + 2.1.1867 -> 2.4.2373; suwayomi-webui: init at 20260929.01
Date: Sun, 06 Sep 2026 22:58:20 +0000
Message-ID: <560397.rc3945529329@nixpkgs.nixlore.dev>
In-Reply-To: <560397.rc3942799360@nixpkgs.nixlore.dev>
References: <560397@nixpkgs.nixlore.dev> <560397.rc3942799360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560397#discussion_r3945529329
X-GitHub-Login: RatCornu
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

I did not succeed to get the same hash during the check of suwayomi-server so I bypassed it by setting the test `currentVersionMD5Sum == localMD5Sum` to `true`
