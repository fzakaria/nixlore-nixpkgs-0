From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo-mcp: init at 2.8.0
Date: Thu, 05 Feb 2026 22:02:59 +0000
Message-ID: <486589.rc2771346424@nixpkgs.nixlore.dev>
In-Reply-To: <486589.rc2770952798@nixpkgs.nixlore.dev>
References: <486589@nixpkgs.nixlore.dev> <486589.rc2770952798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486589#discussion_r2771346424
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/forgejo-mcp/package.nix b/pkgs/by-name/fo/forgejo-mcp/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-THdbGlinpH6ZtVveFEN/wy8ITG6pC+Zs6Leyx+2/hqI=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X main.Version=${finalAttrs.src.rev}"

I don't think so. This should just be the version string, without the `v` prefix.
