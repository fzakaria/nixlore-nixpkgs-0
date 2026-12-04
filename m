From: "teesh3rt" <teesh3rt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] u2c: init at 2.25-unstable-2026-10-05
Date: Fri, 04 Dec 2026 06:48:53 +0000
Message-ID: <595419.rc4796453711@nixpkgs.nixlore.dev>
In-Reply-To: <595419.rc4790567085@nixpkgs.nixlore.dev>
References: <595419@nixpkgs.nixlore.dev> <595419.rc4790567085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595419#discussion_r4796453711
X-GitHub-Login: teesh3rt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/u2/u2c/package.nix b/pkgs/by-name/u2/u2c/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +  };
> +
> +  dontConfigure = true;
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    install -Dm755 $src/bin/u2c.py $out/bin/u2c
> +  '';

done! fixed in the latest commit
