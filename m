From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scilab-bin: 6.1.1 -> 2027.0.0
Date: Sat, 17 Oct 2026 13:54:18 +0000
Message-ID: <572560.rc4302902349@nixpkgs.nixlore.dev>
In-Reply-To: <572560.patch.ff3aa87b2956@nixpkgs.nixlore.dev>
References: <572560@nixpkgs.nixlore.dev> <572560.patch.ff3aa87b2956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572560#discussion_r4302902349
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scilab-bin/package.nix b/pkgs/by-name/sc/scilab-bin/package.nix
> @@ -119,7 +162,25 @@ let
> [...]
> +              libGL
> +              fontconfig
> +              freetype
> +              gtk3
> +            ]
> +          }
> +      done
> +    '';

A better approach is used here: https://github.com/NixOS/nixpkgs/commit/4f4e012af5ada46b24d4e20460c517467a78e389
