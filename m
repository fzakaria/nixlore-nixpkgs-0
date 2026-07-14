From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-appservice-irc: use nodejs-slim_22
Date: Tue, 14 Jul 2026 17:24:06 +0000
Message-ID: <541566.rc3581209283@nixpkgs.nixlore.dev>
In-Reply-To: <541566.patch.c182425f543b@nixpkgs.nixlore.dev>
References: <541566@nixpkgs.nixlore.dev> <541566.patch.c182425f543b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541566#discussion_r3581209283
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matrix-appservice-irc/package.nix b/pkgs/by-name/ma/matrix-appservice-irc/package.nix
> @@ -42,7 +42,7 @@ stdenv.mkDerivation {
>  
>    nativeBuildInputs = [
>      fixup-yarn-lock
> -    nodejs-slim
> +    nodejs-slim_22

It would have been nice to add a comment linking to https://github.com/matrix-org/matrix-appservice-irc/issues/1861.
