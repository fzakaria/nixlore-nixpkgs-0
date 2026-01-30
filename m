From: "mrtnvgr" <mrtnvgr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sg-323: add build options
Date: Fri, 30 Jan 2026 10:29:04 +0000
Message-ID: <485228.rc2745612789@nixpkgs.nixlore.dev>
In-Reply-To: <485228.rc2745327679@nixpkgs.nixlore.dev>
References: <485228@nixpkgs.nixlore.dev> <485228.rc2745327679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485228#discussion_r2745612789
X-GitHub-Login: mrtnvgr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sg/sg-323/package.nix b/pkgs/by-name/sg/sg-323/package.nix
> @@ -29,6 +41,19 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-yAC4YQt8f5kQ03ECAxvoM9wcqna98F4XKcwUQg6l4E0=";
>    };
>  
> +  patches = [
> +    # Adds BUILD_CLAP option
> +    (fetchpatch {
> +      url = "https://github.com/greyboxaudio/SG-323/pull/26.patch";

Should it be in a file next to the package? (e.g. `build-clap.patch`)
