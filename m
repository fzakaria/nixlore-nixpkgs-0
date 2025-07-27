From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcp-nixos: init at 1.0.0
Date: Sun, 27 Jul 2025 20:42:00 +0000
Message-ID: <428868.rc2234127888@nixpkgs.nixlore.dev>
In-Reply-To: <428868.patch.8221e7f78fef@nixpkgs.nixlore.dev>
References: <428868@nixpkgs.nixlore.dev> <428868.patch.8221e7f78fef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428868#discussion_r2234127888
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcp-nixos/package.nix b/pkgs/by-name/mc/mcp-nixos/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    owner = "utensils";
> +    repo = "mcp-nixos";
> +    tag = "v${version}";
> +    hash = "sha256-NwP+zM1VGLOzIm+mLZVK9/9ImFwuiWhRJ9QK3hGpQsY=";
> +  };
> +
> +  patches = [
> +    ./tests-mock-nix-channels.patch

I understand that the filename of this patch is self-explanatory, but usually a comment is added to explain why the patch is required. It would be helpful for maintainers for future reviews, to know if they have to remove it or not, without scrutinizing the patch.
