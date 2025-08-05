From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/treefmt: add markdown-code-runner
Date: Tue, 05 Aug 2025 15:30:54 +0000
Message-ID: <427460.rc2254703655@nixpkgs.nixlore.dev>
In-Reply-To: <427460.rc2254694098@nixpkgs.nixlore.dev>
References: <427460@nixpkgs.nixlore.dev> <427460.rc2254694098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427460#discussion_r2254703655
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/default.nix b/ci/default.nix
> @@ -75,6 +75,23 @@ let
> [...]
> +                  language = "nix";
> +                  command = [ (pkgs.lib.getExe pkgs.nixfmt) ];
> +                };
> +              }
> +            }"
> +          ];
> +          includes = [ "*.md" ];
> +        };

Yeah, I like that better as well.
