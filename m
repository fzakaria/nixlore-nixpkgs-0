From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] asmjit: 0-unstable-2025-02-12 -> 1.18-unstable-2025-11-03 ; blend2d: 0.12 -> 0.21.2-unstable-2025-11-03; pdf4qt: 1.5.1.0 -> 1.5.2.0
Date: Tue, 09 Dec 2025 14:18:33 +0000
Message-ID: <469196.rc2602868385@nixpkgs.nixlore.dev>
In-Reply-To: <469196.rc2602859370@nixpkgs.nixlore.dev>
References: <469196@nixpkgs.nixlore.dev> <469196.rc2602859370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469196#discussion_r2602868385
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdf4qt/package.nix b/pkgs/by-name/pd/pdf4qt/package.nix
> @@ -10,24 +11,27 @@
> [...]
>  
>    patches = [
> -    # lcms2 cmake module only appears when built with vcpkg.
> -    # We directly search for the corresponding libraries and
> -    # header files instead.
> -    ./find_lcms2_path.patch
> +    # https://github.com/JakubMelka/PDF4QT/pull/322
> +    (fetchpatch2 {

the patch removed has been resolved, the fetch patch is for blend2d 0.21.2
