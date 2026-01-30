From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sg-323: add build options
Date: Fri, 30 Jan 2026 13:03:01 +0000
Message-ID: <485228.rc2746166938@nixpkgs.nixlore.dev>
In-Reply-To: <485228.rc2745327679@nixpkgs.nixlore.dev>
References: <485228@nixpkgs.nixlore.dev> <485228.rc2745327679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485228#discussion_r2746166938
X-GitHub-Login: magnetophon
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

That feels better to me, though I don't have good arguments for it.
