From: "malikwirin" <malikwirin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo-mcp: init at 2.8.0
Date: Fri, 06 Feb 2026 13:54:43 +0000
Message-ID: <486589.rc2774273852@nixpkgs.nixlore.dev>
In-Reply-To: <486589.rc2765480890@nixpkgs.nixlore.dev>
References: <486589@nixpkgs.nixlore.dev> <486589.rc2765480890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486589#discussion_r2774273852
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

Now there are two voices so I change it
