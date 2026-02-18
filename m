From: "dstremur" <dstremur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prpll: init at 0.15
Date: Wed, 18 Feb 2026 22:21:22 +0000
Message-ID: <491543.rc2824738129@nixpkgs.nixlore.dev>
In-Reply-To: <491543.rc2824592927@nixpkgs.nixlore.dev>
References: <491543@nixpkgs.nixlore.dev> <491543.rc2824592927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491543#discussion_r2824738129
X-GitHub-Login: dstremur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prpll/package.nix b/pkgs/by-name/pr/prpll/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm755 build-release/prpll $out/bin/prpll
> +
> +    runHook postInstall
> +  '';
> +

Unfortunatly prpll does not have a way to print its version
```
> > ./result/bin/prpll -version 
20260218 23:17:29  Exiting because "version"
20260218 23:17:29  Bye
```
There are no tests in the repo.
