From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] portable generation of configuration files
Date: Fri, 30 Oct 2026 18:53:16 +0000
Message-ID: <577887.rc4427395729@nixpkgs.nixlore.dev>
In-Reply-To: <577887.rc4391155350@nixpkgs.nixlore.dev>
References: <577887@nixpkgs.nixlore.dev> <577887.rc4391155350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577887#discussion_r4427395729
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/generated-files.nix b/pkgs/pkgs-lib/generated-files.nix
> @@ -0,0 +1,182 @@
> [...]
> +                description = ''
> +                  Content of the file. If this is not `null`, `source` defaults
> +                  to a store path with this content.
> +                '';
> +              };
> +
> +              source = lib.mkOption {
> +                type = lib.types.path;

yes - adding a test on this
