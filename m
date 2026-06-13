From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] music-assistant: 2.8.7 -> 2.9.4
Date: Sat, 13 Jun 2026 20:50:28 +0000
Message-ID: <523179.rc3408590673@nixpkgs.nixlore.dev>
In-Reply-To: <523179.r4432123946@nixpkgs.nixlore.dev>
References: <523179@nixpkgs.nixlore.dev> <523179.r4432123946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523179#discussion_r3408590673
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beat-this/default.nix b/pkgs/development/python-modules/beat-this/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +    final0Ckpt = fetchurl {
> +      url = "https://cloud.cp.jku.at/public.php/dav/files/7ik4RrBKTS273gp/final0.ckpt";
> +      hash = "sha256-jDKLRfWdjdPf8hklP/ao1kgr5X0BM6KRQOL+u/jrgzE=";
> +    };
> +    small0Ckpt = fetchurl {
> +      url = "https://cloud.cp.jku.at/public.php/dav/files/7ik4RrBKTS273gp/small0.ckpt";
> +      hash = "sha256-YHS+LE1JDF9hAfzDdKHscq6TRW4ju2AZeDuEn13H1Hs=";
> +    };

Add a reference where you found those artifacts. And are these only required for the tests? Are consumers supposed to provide their own?
