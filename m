From: "t4ccer" <t4ccer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cgsuite: init at 2.1.1
Date: Fri, 11 Sep 2026 11:31:27 +0000
Message-ID: <549636.rc3988702439@nixpkgs.nixlore.dev>
In-Reply-To: <549636.rc3984395801@nixpkgs.nixlore.dev>
References: <549636@nixpkgs.nixlore.dev> <549636.rc3984395801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549636#discussion_r3988702439
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cg/cgsuite/package.nix b/pkgs/by-name/cg/cgsuite/package.nix
> @@ -0,0 +1,187 @@
> [...]
> +      runHook postInstall
> +    '';
> +
> +    doCheck = false;
> +  };
> +
> +  netbeansPlatform = fetchurl {
> +    url = "https://archive.apache.org/dist/netbeans/netbeans/17/netbeans-17-bin.zip";

Sure, why not
