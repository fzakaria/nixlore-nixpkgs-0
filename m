From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spidermonkey_140: Add patch to support powerpc64-*-gnuabielfv* triplet format
Date: Sun, 16 Aug 2026 18:04:16 +0000
Message-ID: <462576.rc3792468583@nixpkgs.nixlore.dev>
In-Reply-To: <462576.patch.4e7beb265f00@nixpkgs.nixlore.dev>
References: <462576@nixpkgs.nixlore.dev> <462576.patch.4e7beb265f00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462576#discussion_r3792468583
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/spidermonkey/common.nix b/pkgs/development/interpreters/spidermonkey/common.nix
> @@ -52,6 +52,9 @@ stdenv.mkDerivation (finalAttrs: {
>      # use pkg-config for all systems
>      ./always-check-for-pkg-config-128.patch
>      ./allow-system-s-nspr-and-icu-on-bootstrapped-sysroot-128.patch
> +
> +    # Add support for --rust-{host,target}-triplet
> +    ./add-rust-triplet-options.patch

Is there a chance we can upstream this?
