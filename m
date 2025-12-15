From: "shunueda" <shunueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] homerow: init at 1.5.3
Date: Mon, 15 Dec 2025 04:39:49 +0000
Message-ID: <470905.rc2617908391@nixpkgs.nixlore.dev>
In-Reply-To: <470905.rc2617857693@nixpkgs.nixlore.dev>
References: <470905@nixpkgs.nixlore.dev> <470905.rc2617857693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470905#discussion_r2617908391
X-GitHub-Login: shunueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/homerow/package.nix b/pkgs/by-name/ho/homerow/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +    mkdir -p "$out/Applications"
> +    cp -r *.app "$out/Applications"
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };

Thanks for the review, I misunderstood how nix-update-script worked. Removed.
