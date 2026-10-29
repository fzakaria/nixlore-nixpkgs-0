From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code: default to darwin system certificate bundle
Date: Thu, 29 Oct 2026 00:05:57 +0000
Message-ID: <579756.rc4407380170@nixpkgs.nixlore.dev>
In-Reply-To: <579756.patch.954fbba7f372@nixpkgs.nixlore.dev>
References: <579756@nixpkgs.nixlore.dev> <579756.patch.954fbba7f372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579756#discussion_r4407380170
X-GitHub-Login: booxter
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

We could keep using binary wrapper on `!isDarwin`.
