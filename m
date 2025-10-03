From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cups-brother-mfcj995dw: init at 1.0.5-0
Date: Fri, 03 Oct 2025 13:34:42 +0000
Message-ID: <448098.rc2401934956@nixpkgs.nixlore.dev>
In-Reply-To: <448098.patch.c7a6cbb610ac@nixpkgs.nixlore.dev>
References: <448098@nixpkgs.nixlore.dev> <448098.patch.c7a6cbb610ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448098#discussion_r2401934956
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cups-brother-mfcj995dw/package.nix b/pkgs/by-name/cu/cups-brother-mfcj995dw/package.nix
> @@ -0,0 +1,108 @@
> [...]
> +
> +    runHook postUnpack
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    substituteInPlace $out/opt/brother/Printers/${model}/lpd/filter_${model} \

move to postPatch
