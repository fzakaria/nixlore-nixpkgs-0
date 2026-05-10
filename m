From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macaulay2: init at 1.25.11
Date: Sun, 10 May 2026 04:19:24 +0000
Message-ID: <514876.rc3214296743@nixpkgs.nixlore.dev>
In-Reply-To: <514876.rc3212231505@nixpkgs.nixlore.dev>
References: <514876@nixpkgs.nixlore.dev> <514876.rc3212231505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514876#discussion_r3214296743
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/macaulay2/package.nix b/pkgs/by-name/ma/macaulay2/package.nix
> @@ -0,0 +1,248 @@
> [...]
> +
> +  preConfigure = ''
> +    cd BUILD/build
> +  '';
> +
> +  configureScript = "../../configure";
> +
> +  configureFlags = [

Oops I remember that when I tested it it did spend a bit "installing" the distributed packages.

It didn't run any examples thanks to having those cached so I was happy with how little time it took but I definitely was a bit quick to say that "it worked" :P
