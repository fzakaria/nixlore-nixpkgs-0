From: "prescientmoon" <prescientmoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Sat, 22 Aug 2026 12:02:13 +0000
Message-ID: <547171.rc3835987647@nixpkgs.nixlore.dev>
In-Reply-To: <547171.rc3821143332@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev> <547171.rc3821143332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#discussion_r3835987647
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/generate.py b/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/generate.py
> @@ -0,0 +1,153 @@
> [...]
> +                            binary,
> +                        ],
> +                        capture_output=not args.verbose,
> +                        check=True,
> +                        text=True,
> +                    )
> +            except subprocess.CalledProcessError as e:
> +                raise SecretsError(f"Error generating '{entry}': {e.stderr}")

This would also be solved by the solution I proposed on the other thread (the one about `ctrl-c`-induced inconsistencies)
