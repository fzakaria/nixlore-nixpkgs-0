From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kawa: init at 3.1.1
Date: Mon, 11 Aug 2025 05:20:10 +0000
Message-ID: <429133.rc2265717035@nixpkgs.nixlore.dev>
In-Reply-To: <429133.rc2258037622@nixpkgs.nixlore.dev>
References: <429133@nixpkgs.nixlore.dev> <429133.rc2258037622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429133#discussion_r2265717035
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kawa/package.nix b/pkgs/by-name/ka/kawa/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +  jdk11,
> +  ant,
> +  makeWrapper,
> +  texinfo,
> +  zip,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {

```
       > checking for cc... no
       > checking for cl.exe... no
       > configure: error: in `/nix/var/nix/builds/nix-build-kawa-3.1.1.drv-40068-170642079/kawa-3.1.1/bin':
       > configure: error: no acceptable C compiler found in $PATH
       > See `config.log' for more details
       > configure: error: ./configure failed for bin
       For full logs, run:
         nix log /nix/store/m5gl1kzkgj50rifip7xiphl0fdxn0jwr-kawa-3.1.1.drv
         ```
