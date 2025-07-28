From: "amadejkastelic" <amadejkastelic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcp-nixos: init at 1.0.0
Date: Mon, 28 Jul 2025 06:52:17 +0000
Message-ID: <428868.rc2234930674@nixpkgs.nixlore.dev>
In-Reply-To: <428868.rc2234127888@nixpkgs.nixlore.dev>
References: <428868@nixpkgs.nixlore.dev> <428868.rc2234127888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428868#discussion_r2234930674
X-GitHub-Login: amadejkastelic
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

I agree. Added a comment.
