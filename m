From: "thomwiggers" <thomwiggers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: 2025-final -> 2026.20261101
Date: Thu, 10 Dec 2026 16:13:38 +0000
Message-ID: <582441.rc4875426312@nixpkgs.nixlore.dev>
In-Reply-To: <582441.rc4875394943@nixpkgs.nixlore.dev>
References: <582441@nixpkgs.nixlore.dev> <582441.rc4875394943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582441#discussion_r4875426312
X-GitHub-Login: thomwiggers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
> @@ -438,16 +419,19 @@ let
> [...]
> +      lppl11
>        lppl12
>        lppl13a
>        lppl13c
>        mit
>        ofl
>        publicDomain
> +      unfree

Claude claims that this is the result of `juniamaroc-beamer` containing some protected assets
