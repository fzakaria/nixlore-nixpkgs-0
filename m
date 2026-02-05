From: "malikwirin" <malikwirin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo-mcp: init at 2.8.0
Date: Thu, 05 Feb 2026 17:30:37 +0000
Message-ID: <486589.rc2770323041@nixpkgs.nixlore.dev>
In-Reply-To: <486589.rc2769148303@nixpkgs.nixlore.dev>
References: <486589@nixpkgs.nixlore.dev> <486589.rc2769148303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486589#discussion_r2770323041
X-GitHub-Login: malikwirin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/forgejo-mcp/package.nix b/pkgs/by-name/fo/forgejo-mcp/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  buildGoModule,
> +  fetchFromCodeberg,
> +  nix-update-script,
> +}:
> +
> +buildGoModule (finalAttrs: {
> +  pname = "forgejo-mcp";
> +  version = "2.8.0";

I am not able. I never had this issue befor. it started yesterday for all my PRs on every Repo. The edit button just vanished
