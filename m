From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] findutils: enable strictDeps, enable structuredAttrs, use --replace-fail
Date: Sun, 02 Aug 2026 21:28:40 +0000
Message-ID: <548570.rc3700339424@nixpkgs.nixlore.dev>
In-Reply-To: <548570.patch.1938a54c07a3@nixpkgs.nixlore.dev>
References: <548570@nixpkgs.nixlore.dev> <548570.patch.1938a54c07a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548570#discussion_r3700339424
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/findutils/default.nix b/pkgs/tools/misc/findutils/default.nix
> @@ -31,6 +31,8 @@ stdenv.mkDerivation (finalAttrs: {
>    nativeBuildInputs = [ updateAutotoolsGnuConfigScriptsHook ];
>    buildInputs = [ coreutils ]; # bin/updatedb script needs to call sort
>  
> +  strictDeps = true;

Maybe keep it close to `__structuredAttrs`?
