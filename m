From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] minimal-bootstrap: lots of updates
Date: Mon, 06 Oct 2025 17:53:32 +0000
Message-ID: <448701.rc2407702564@nixpkgs.nixlore.dev>
In-Reply-To: <448701.patch.5d6cff8d64af@nixpkgs.nixlore.dev>
References: <448701@nixpkgs.nixlore.dev> <448701.patch.5d6cff8d64af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448701#discussion_r2407702564
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/make-bootstrap-sources.nix b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/make-bootstrap-sources.nix
> @@ -40,15 +40,6 @@ fetchFromGitHub {
> [...]
> -    # aarch64: syscall: mkdir -> mkdirat
> -    # https://github.com/oriansj/M2libc/pull/17
> -    patch -Np1 -d $out/M2libc -i ${
> -      (fetchpatch {
> -        url = "https://github.com/oriansj/M2libc/commit/ff7c3023b3ab6cfcffc5364620b25f8d0279e96b.patch";
> -        hash = "sha256-QAKddv4TixIQHpFa9SVu9fAkeKbzhQaxjaWzW2yJy7A=";
> -      })
> -    }

Cool!
