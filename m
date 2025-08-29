From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-pray: init at 0.1.13
Date: Fri, 29 Aug 2025 12:03:55 +0000
Message-ID: <437976.rc2309988638@nixpkgs.nixlore.dev>
In-Reply-To: <437976.r3168479041@nixpkgs.nixlore.dev>
References: <437976@nixpkgs.nixlore.dev> <437976.r3168479041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437976#discussion_r2309988638
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-pray/package.nix b/pkgs/by-name/go/go-pray/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    hash = "sha256-wi/sUjzNbVLbqwtM1BglmXgkaqMamjIsGS6EjlyeC9Y=";
> +  };
> +  vendorHash = "sha256-qMTg2Vsk0nte1O8sbNWN5CCCpgpWLvcb2RuGMoEngYE=";
> +
> +  nativeBuildInputs = with pkgs; [
> +    pkg-config
> +    alsa-lib.dev
> +  ];

```suggestion
  nativeBuildInputs = [
    pkg-config
    alsa-lib
  ];
```
No need to specify .dev outputs, mkDerivation already pulls them
