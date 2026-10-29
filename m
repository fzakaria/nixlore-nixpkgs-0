From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code: default to darwin system certificate bundle
Date: Thu, 29 Oct 2026 16:22:14 +0000
Message-ID: <579756.rc4414960773@nixpkgs.nixlore.dev>
In-Reply-To: <579756.rc4407380170@nixpkgs.nixlore.dev>
References: <579756@nixpkgs.nixlore.dev> <579756.rc4407380170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579756#discussion_r4414960773
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/claude-code/package.nix b/pkgs/by-name/cl/claude-code/package.nix
> @@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
>    dontStrip = true;
>  
>    nativeBuildInputs = [
> -    makeBinaryWrapper
> +    makeShellWrapper

The stdenv documentation favors makeBinaryWrapper specifically because of Darwin. I'm not sure it's worth switching based on platform?
