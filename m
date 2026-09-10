From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omp: init at 18.1.17
Date: Thu, 10 Sep 2026 14:57:38 +0000
Message-ID: <552262.rc3980421859@nixpkgs.nixlore.dev>
In-Reply-To: <552262.rc3980209415@nixpkgs.nixlore.dev>
References: <552262@nixpkgs.nixlore.dev> <552262.rc3980209415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552262#discussion_r3980421859
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/om/omp/package.nix b/pkgs/by-name/om/omp/package.nix
> @@ -0,0 +1,249 @@
> [...]
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/lib/omp
> +    cp -R packages python node_modules $out/lib/omp/

See https://github.com/NixOS/nixpkgs/pull/552262#discussion_r3797258864
