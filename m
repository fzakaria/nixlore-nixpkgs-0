From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writeHaskell: allow providing function for libraries
Date: Tue, 05 May 2026 17:50:05 +0000
Message-ID: <516955.rc3190474102@nixpkgs.nixlore.dev>
In-Reply-To: <516955.patch.7a72b3ecb54c@nixpkgs.nixlore.dev>
References: <516955@nixpkgs.nixlore.dev> <516955.patch.7a72b3ecb54c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516955#discussion_r3190474102
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/writers/scripts.nix b/pkgs/build-support/writers/scripts.nix
> @@ -17,6 +17,7 @@ let
>      last
>      optionalString
>      strings
> +    toFunction

Let-bind this function here because it will be useful in the future when we make similar changes for more writers such as ruby, lua and perl.
