From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuple: init at 3.2.0
Date: Tue, 03 Mar 2026 11:18:29 +0000
Message-ID: <495506.rc2877675356@nixpkgs.nixlore.dev>
In-Reply-To: <495506.rc2872173478@nixpkgs.nixlore.dev>
References: <495506@nixpkgs.nixlore.dev> <495506.rc2872173478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495506#discussion_r2877675356
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuple/linux.nix b/pkgs/by-name/tu/tuple/linux.nix
> @@ -0,0 +1,42 @@
> [...]
> +  dontUnpack = true;
> +  dontBuild = true;
> +  dontPatchELF = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/libexec

Thank you for the feedback, updated!
