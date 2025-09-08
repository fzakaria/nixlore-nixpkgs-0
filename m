From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plakar: init at 1.0.3
Date: Mon, 08 Sep 2025 19:09:09 +0000
Message-ID: <440426.rc2331133974@nixpkgs.nixlore.dev>
In-Reply-To: <440426.rc2329237035@nixpkgs.nixlore.dev>
References: <440426@nixpkgs.nixlore.dev> <440426.rc2329237035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440426#discussion_r2331133974
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plakar/package.nix b/pkgs/by-name/pl/plakar/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +      ]
> +      ++ lib.optionals stdenv.isDarwin [
> +        "TestBTreeScanMemory"
> +        "TestBTreeScanPebble"
> +      ];
> +    in
> +    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
> +

That's odd… Well, then disregard my comment about removing the skipped tests :) Maybe my build was cached 🤔
