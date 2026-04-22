From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dumpyara: init at 1.1.0
Date: Wed, 22 Apr 2026 14:58:27 +0000
Message-ID: <443108.rc3124885259@nixpkgs.nixlore.dev>
In-Reply-To: <443108.patch.2da27b8c58f1@nixpkgs.nixlore.dev>
References: <443108@nixpkgs.nixlore.dev> <443108.patch.2da27b8c58f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443108#discussion_r3124885259
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/dumpyara/package.nix b/pkgs/by-name/du/dumpyara/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +          dumpyara system.zip
> +          touch $out
> +        '';
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = {
> +    description = "Android firmware dumper, rewritten in Python";

Will users care about this description? It doesn't even mention which project is it rewritten from. How about just "Android firmware dumper"
