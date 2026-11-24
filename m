From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ant: build from source
Date: Tue, 24 Nov 2026 14:57:57 +0000
Message-ID: <592514.rc4681898452@nixpkgs.nixlore.dev>
In-Reply-To: <592514.patch.49d6db972db6@nixpkgs.nixlore.dev>
References: <592514@nixpkgs.nixlore.dev> <592514.patch.49d6db972db6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592514#discussion_r4681898452
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/ant/package.nix b/pkgs/by-name/an/ant/package.nix
> @@ -2,83 +2,57 @@
> [...]
> +  buildPhase = ''
> +    runHook preBuild
> +    ./build.sh
> +    runHook postBuild
> +  '';
> 
> -    chmod +x $out/bin/ant
> +  installPhase = ''

```suggestion
  installPhase = ''
    runHook preInstall
```
