From: "AiyionPrime" <AiyionPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uradvd: init at 0-unstable-2025-08-16
Date: Thu, 11 Sep 2025 11:51:48 +0000
Message-ID: <441481.rc2340431506@nixpkgs.nixlore.dev>
In-Reply-To: <441481.rc2338770449@nixpkgs.nixlore.dev>
References: <441481@nixpkgs.nixlore.dev> <441481.rc2338770449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441481#discussion_r2340431506
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ur/uradvd/package.nix b/pkgs/by-name/ur/uradvd/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/bin
> +    install -m755 uradvd "$out/bin"
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {

resolved in 6c6bc1bd9d5f1f8a30dcb5a07ada478da71d2954
