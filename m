From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: switch builder to use extendMkDerivation pattern
Date: Sat, 10 Jan 2026 19:20:50 +0000
Message-ID: <478575.rc2678915398@nixpkgs.nixlore.dev>
In-Reply-To: <478575.rc2678627031@nixpkgs.nixlore.dev>
References: <478575@nixpkgs.nixlore.dev> <478575.rc2678627031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478575#discussion_r2678915398
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/builder/linux.nix b/pkgs/applications/editors/jetbrains/builder/linux.nix
> @@ -18,163 +18,176 @@
> [...]
> +
> +      buildInputs = [
> +        stdenv.cc.cc
> +        fontconfig
> +        libGL
> +        libX11
> +      ]
> +      ++ (args.buildInputs or [ ]);

See my comment above, I'll switch all of these cases to that pattern.
