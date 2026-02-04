From: "malikwirin" <malikwirin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo-mcp: init at 2.8.0
Date: Wed, 04 Feb 2026 19:30:31 +0000
Message-ID: <486589.rc2765659774@nixpkgs.nixlore.dev>
In-Reply-To: <486589.rc2765480890@nixpkgs.nixlore.dev>
References: <486589@nixpkgs.nixlore.dev> <486589.rc2765480890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486589#discussion_r2765659774
X-GitHub-Login: malikwirin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/forgejo-mcp/package.nix b/pkgs/by-name/fo/forgejo-mcp/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  {
> +    pname = "forgejo-mcp";
> +    version = "2.8.0";
> +
> +    src = fetchFromCodeberg {
> +      owner = "goern";
> +      repo = "forgejo-mcp";
> +      rev = tag;

I believe we are supposed to use rev instead of tag
