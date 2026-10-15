From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/6]_cosh:_0.4.0_=E2=86=92_0.4.1;_vimPlugins.cosh:_i?= =?utf-8?q?nit_at_0.4.1?=
Date: Thu, 15 Oct 2026 14:43:23 +0000
Message-ID: <574272.rc4284430279@nixpkgs.nixlore.dev>
In-Reply-To: <574272.rc4284372462@nixpkgs.nixlore.dev>
References: <574272@nixpkgs.nixlore.dev> <574272.rc4284372462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574272#discussion_r4284430279
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosh/package.nix b/pkgs/by-name/co/cosh/package.nix
> @@ -59,10 +59,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> -  # Tests require:
> -  # • /etc/resolv.conf (VM::new panics without)
> -  # • PostgreSQL/MySQL services for some DB tests
> -  doCheck = false;
> +  doCheck = true;
> +
> +  checkFlags = [
> +    # check fails in the sandbox

I was thinking the same too.
