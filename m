From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.mcp: 1.29.0 -> 2.2.0
Date: Wed, 21 Oct 2026 20:42:55 +0000
Message-ID: <575004.rc4341751862@nixpkgs.nixlore.dev>
In-Reply-To: <575004.rc4335690001@nixpkgs.nixlore.dev>
References: <575004@nixpkgs.nixlore.dev> <575004.rc4335690001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575004#discussion_r4341751862
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -414,6 +414,7 @@ mapAliases {
>    mathlibtools = throw "mathlibtools has been removed because the upstream repository was archived in 2023"; # added 2025-07-09
>    matlink-gpapi = throw "'matlink-gpapi' has been removed as it was broken and unmaintained"; # Added 2025-11-09
>    maubot = throw "'maubot' has been promoted to a top-level attribute: `pkgs.maubot`"; # added 2026-07-12
> +  mcp_2 = mcp; # added 2026-10-16

`python3Packages.mcp` cannot be an alias because that would prevent its use within Nixpkgs.
