From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.omegaconf: 2.3.1 -> 2.4.0
Date: Sat, 21 Nov 2026 22:01:58 +0000
Message-ID: <591340.rc4655212455@nixpkgs.nixlore.dev>
In-Reply-To: <591340.patch.796d9506564c@nixpkgs.nixlore.dev>
References: <591340@nixpkgs.nixlore.dev> <591340.patch.796d9506564c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591340#discussion_r4655212455
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/omegaconf/default.nix b/pkgs/development/python-modules/omegaconf/default.nix
> @@ -17,35 +18,24 @@
> [...]
> -  nativeBuildInputs = [ jre_minimal ];
> +  nativeBuildInputs = [
> +    jre_minimal
> +  ];
>  
>    dependencies = [
> +    typing-extensions
>      antlr4-python3-runtime

If the antlr4 runtime is now vendored, we should unvendor it if possible, or else remove this dependency.
