From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] jj-pre-push: init at 0.2.1
Date: Wed, 08 Oct 2025 06:45:28 +0000
Message-ID: <449779.rc2412747974@nixpkgs.nixlore.dev>
In-Reply-To: <449779.patch.e0345c0a7f18@nixpkgs.nixlore.dev>
References: <449779@nixpkgs.nixlore.dev> <449779.patch.e0345c0a7f18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449779#discussion_r2412747974
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jj/jj-pre-push/package.nix b/pkgs/by-name/jj/jj-pre-push/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  };
> +
> +  build-system = [
> +    python3Packages.uv-build
> +  ];
> +
> +  dependencies = with python3Packages; [
> +    typer-slim

this one needs to be backported too
