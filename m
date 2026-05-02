From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/top-level: remove unused let bindings
Date: Sat, 02 May 2026 11:56:34 +0000
Message-ID: <515627.rc3176585218@nixpkgs.nixlore.dev>
In-Reply-To: <515627.patch.61d753a276ec@nixpkgs.nixlore.dev>
References: <515627@nixpkgs.nixlore.dev> <515627.patch.61d753a276ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515627#discussion_r3176585218
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/variants.nix b/pkgs/top-level/variants.nix
> @@ -11,16 +11,6 @@
> [...]
> -  makeLLVMParsedPlatform =
> -    parsed:
> -    (
> -      parsed
> -      // {
> -        abi = lib.systems.parse.abis.llvm;
> -      }
> -    );

@RossComputerGuy is this supposed to be used somewhere?
