From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.qhs: fix dependency bounds and tests
Date: Fri, 08 May 2026 08:06:49 +0000
Message-ID: <517630.rc3207301088@nixpkgs.nixlore.dev>
In-Reply-To: <517630@nixpkgs.nixlore.dev>
References: <517630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517630#discussion_r3207301088
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/patches/qhs-0.4.1-ghc-9.10.patch b/pkgs/development/haskell-modules/patches/qhs-0.4.1-ghc-9.10.patch
> @@ -0,0 +1,31 @@
> [...]
> +@@ -38 +38 @@ library qhs-lib
> +-                      , containers >= 0.6 && < 0.7
> ++                      , containers >= 0.6 && < 0.8
> +@@ -65,2 +65,2 @@ test-suite spec
> +-                      , containers >= 0.6 && < 0.7
> +-                      , extra >= 1.7 && < 1.8
> ++                      , containers >= 0.6 && < 0.8
> ++                      , extra >= 1.7 && < 1.9

Is there a specific reason why this uses a patch to bump these bounds instead of `doJailbreak` or is it just that you didn't know about that function? :)
