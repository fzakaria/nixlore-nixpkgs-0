From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-appservice-irc: use nodejs-slim_22
Date: Tue, 14 Jul 2026 19:18:55 +0000
Message-ID: <541566.rc3581969378@nixpkgs.nixlore.dev>
In-Reply-To: <541566.rc3581209283@nixpkgs.nixlore.dev>
References: <541566@nixpkgs.nixlore.dev> <541566.rc3581209283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541566#discussion_r3581969378
X-GitHub-Login: etu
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

Yeah, finding that issue was a bit weird though since it states that it breaks on 22 which I don't agree with as it works on 22 but breaks on 24.
