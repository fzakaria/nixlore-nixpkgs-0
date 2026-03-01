From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/cli: add toCommandLineString and toCommandLineStringGNU functions
Date: Sun, 01 Mar 2026 16:50:57 +0000
Message-ID: <494876.rc2869473815@nixpkgs.nixlore.dev>
In-Reply-To: <494876.rc2865906803@nixpkgs.nixlore.dev>
References: <494876@nixpkgs.nixlore.dev> <494876.rc2865906803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494876#discussion_r2869473815
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/cli.nix b/lib/cli.nix
> @@ -251,6 +251,67 @@
> [...]
> +
> +    ```nix
> +    lib.cli.toCommandLineString { } { seed = ''"$(( RANDOM % 256 ))"''; }
> +    => "--seed \"$(( RANDOM % 256 ))\""
> +    ```
> +    :::
> +  */
> +  toCommandLineString = optionFormat: attrs: toString (lib.cli.toCommandLine optionFormat attrs);

Understood. I will leave this PR open for some time in case someone wants to advocate for the `toCommandLineString` and `toCommandLineStringGNU` functions.
