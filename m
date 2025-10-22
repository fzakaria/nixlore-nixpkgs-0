From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] agda: parameterize agda infrastructure by Agda executable name
Date: Wed, 22 Oct 2025 15:42:16 +0000
Message-ID: <452961.rc2452539237@nixpkgs.nixlore.dev>
In-Reply-To: <452961.patch.55ac814fa917@nixpkgs.nixlore.dev>
References: <452961@nixpkgs.nixlore.dev> <452961.patch.55ac814fa917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452961#discussion_r2452539237
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/agda/override-with-backend.nix b/nixos/tests/agda/override-with-backend.nix
> @@ -0,0 +1,71 @@
> [...]
> +        cat << EOF > Main.hs
> +        module Main where
> +
> +        import Agda.Main ( runAgda )
> +
> +        main :: IO ()
> +        main = runAgda []
> +        EOF

I'd land this into the directory rather than use `cat`.
