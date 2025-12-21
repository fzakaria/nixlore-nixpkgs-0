From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sub-store: init at 2.20.61; sub-store-frontend: init at 2.15.85
Date: Sun, 21 Dec 2025 04:31:13 +0000
Message-ID: <472396.rc2637538263@nixpkgs.nixlore.dev>
In-Reply-To: <472396.rc2637528057@nixpkgs.nixlore.dev>
References: <472396@nixpkgs.nixlore.dev> <472396.rc2637528057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472396#discussion_r2637538263
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/sub-store-frontend/package.nix b/pkgs/by-name/su/sub-store-frontend/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    cp -r dist $out
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {

`sub-store-frontend` supports independent deployment.
