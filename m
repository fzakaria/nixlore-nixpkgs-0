From: "AiyionPrime" <AiyionPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] interval-tree: init at 3.1.1
Date: Fri, 19 Jun 2026 18:05:58 +0000
Message-ID: <533356.rc3443995013@nixpkgs.nixlore.dev>
In-Reply-To: <533356.rc3443965974@nixpkgs.nixlore.dev>
References: <533356@nixpkgs.nixlore.dev> <533356.rc3443965974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533356#discussion_r3443995013
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/interval-tree/package.nix b/pkgs/by-name/in/interval-tree/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    cp -r $src/include/ $out/
> +
> +    runHook postInstall
> +  '';
> +
> +  __structuredAttrs = true;
> +  strictDeps = true;
> +

resolved in c17ace085f032c65bab5b731bb6b334709045ef2
