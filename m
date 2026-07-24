From: "fliiiix" <fliiiix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rspamd: replace deprecated pcre with pcre2
Date: Fri, 24 Jul 2026 11:46:51 +0000
Message-ID: <545208.rc3645102349@nixpkgs.nixlore.dev>
In-Reply-To: <545208.patch.3618012eeb96@nixpkgs.nixlore.dev>
References: <545208@nixpkgs.nixlore.dev> <545208.patch.3618012eeb96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545208#discussion_r3645102349
X-GitHub-Login: fliiiix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rs/rspamd/package.nix b/pkgs/by-name/rs/rspamd/package.nix
> @@ -92,6 +92,7 @@ stdenv.mkDerivation (finalAttrs: {
>      (cmakeBool' "ENABLE_HYPERSCAN" true)
>      (cmakeBool' "ENABLE_JEMALLOC" true)
>      (cmakeBool' "ENABLE_LUAJIT" withLuaJIT)
> +    # pcre2 jit seems to cause crashes: https://github.com/NixOS/nixpkgs/pull/181908

i assume this bug is gone now? then the comment here should be probably removed?
