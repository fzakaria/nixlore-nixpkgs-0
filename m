From: "znaniye" <znaniye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] renode: dotnet sdk 6 -> 9
Date: Sun, 14 Dec 2025 16:22:41 +0000
Message-ID: <470522.rc2617290701@nixpkgs.nixlore.dev>
In-Reply-To: <470522.rc2616582837@nixpkgs.nixlore.dev>
References: <470522@nixpkgs.nixlore.dev> <470522.rc2616582837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470522#discussion_r2617290701
X-GitHub-Login: znaniye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/renode/package.nix b/pkgs/by-name/re/renode/package.nix
> @@ -131,7 +158,7 @@ buildDotnetModule rec {
>      mkdir -p lib/resources
>      ln -s ${resources}/* lib/resources/
>  
> -    mkdir output
> +    mkdir -p output

Because I was testing this with an local `src` and `output` already exists there and, I forgot to remove this `-p`, lol. Fixed.
