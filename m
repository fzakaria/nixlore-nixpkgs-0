From: "codgician" <codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sasl-xoauth2: init at 0.27
Date: Mon, 11 Aug 2025 15:18:26 +0000
Message-ID: <432579.rc2267105406@nixpkgs.nixlore.dev>
In-Reply-To: <432579.rc2267040229@nixpkgs.nixlore.dev>
References: <432579@nixpkgs.nixlore.dev> <432579.rc2267040229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432579#discussion_r2267105406
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sasl-xoauth2/package.nix b/pkgs/by-name/sa/sasl-xoauth2/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +  fixupPhase = ''
> +    runHook preFixup
> +
> +    patchShebangs $out/bin
> +
> +    runHook postFixup
> +  '';
> +

Thanks! Since this project has a custom tag prefix `release-`, I used `gitUpdater` instead due to it being able to define `rev-prefix` more clearly. Tested locally.
