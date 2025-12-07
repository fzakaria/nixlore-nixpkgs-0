From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskell.{compiler,packages}.microhs: init at 0.15.4.0
Date: Sun, 07 Dec 2025 16:30:49 +0000
Message-ID: <460845.rc2596428537@nixpkgs.nixlore.dev>
In-Reply-To: <460845.rc2545739540@nixpkgs.nixlore.dev>
References: <460845@nixpkgs.nixlore.dev> <460845.rc2545739540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460845#discussion_r2596428537
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/microhs/boot.nix b/pkgs/development/compilers/microhs/boot.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  doInstallCheck = true;
> +
> +  installCheckPhase = ''
> +    $out/bin/mhs --version

Probably best to use `versionCheckHook`!
