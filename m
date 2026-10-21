From: "malikwirin" <malikwirin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.mcp: 1.29.0 -> 2.2.0
Date: Wed, 21 Oct 2026 20:40:09 +0000
Message-ID: <575004.rc4341726844@nixpkgs.nixlore.dev>
In-Reply-To: <575004.rc4335690001@nixpkgs.nixlore.dev>
References: <575004@nixpkgs.nixlore.dev> <575004.rc4335690001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575004#discussion_r4341726844
X-GitHub-Login: malikwirin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -414,6 +414,7 @@ mapAliases {
>    mathlibtools = throw "mathlibtools has been removed because the upstream repository was archived in 2023"; # added 2025-07-09
>    matlink-gpapi = throw "'matlink-gpapi' has been removed as it was broken and unmaintained"; # Added 2025-11-09
>    maubot = throw "'maubot' has been promoted to a top-level attribute: `pkgs.maubot`"; # added 2026-07-12
> +  mcp_2 = mcp; # added 2026-10-16

@dotlambda why do you think so. `mcp` as an alias would than be a pointer pointing to the neweset version of it. This way it looks more like a report of a current circumstance
