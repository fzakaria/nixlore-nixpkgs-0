From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex: 0.92.0 -> 0.111.0
Date: Sun, 08 Mar 2026 13:53:10 +0000
Message-ID: <497713.rc2901870694@nixpkgs.nixlore.dev>
In-Reply-To: <497713.patch.2f022e6d9ed7@nixpkgs.nixlore.dev>
References: <497713@nixpkgs.nixlore.dev> <497713.patch.2f022e6d9ed7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497713#discussion_r2901870694
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
> @@ -43,6 +43,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    buildInputs = [
>      libclang
>      openssl
> +    libcap

Make this conditional on Linux.
