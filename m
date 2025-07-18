From: "eripa" <eripa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blowfish-tools: init at 1.10.0
Date: Fri, 18 Jul 2025 01:50:28 +0000
Message-ID: <426247.rc2214702840@nixpkgs.nixlore.dev>
In-Reply-To: <426247.rc2214623888@nixpkgs.nixlore.dev>
References: <426247@nixpkgs.nixlore.dev> <426247.rc2214623888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426247#discussion_r2214702840
X-GitHub-Login: eripa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blowfish-tools/package.nix b/pkgs/by-name/bl/blowfish-tools/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  npmDepsHash = "sha256-P6XHXR4QcVCRz5ju36OzCTNxXtW9RYxkfhbp7kJVfoY=";
> +
> +  meta = {
> +    description = "CLI to initialize and configure a Blowfish project";
> +    homepage = "https://blowfish.page";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ ];

Thanks, I wasn't sure. I can add myself for now.
