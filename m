From: "luytan" <luytan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cardwire: init and nixos/cardwired: init
Date: Wed, 12 Aug 2026 11:02:36 +0000
Message-ID: <520557.rc3765789609@nixpkgs.nixlore.dev>
In-Reply-To: <520557.rc3762454453@nixpkgs.nixlore.dev>
References: <520557@nixpkgs.nixlore.dev> <520557.rc3762454453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520557#discussion_r3765789609
X-GitHub-Login: luytan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cardwire/package.nix b/pkgs/by-name/ca/cardwire/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +      }
> +  '';
> +
> +  passthru.tests.cardwire = nixosTests.cardwire;
> +
> +  meta = {
> +    description = "GPU manager for laptop and workstation";
> +    platforms = [ "x86_64-linux" ];

i wasn't sure if i wanted to include it since cardwire should work on aarch64 but wasn't tested. Including it shouldn't hurt
