From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud: build from source
Date: Mon, 15 Sep 2025 14:20:46 +0000
Message-ID: <442910.rc2349176943@nixpkgs.nixlore.dev>
In-Reply-To: <442910.patch.92e88666c246@nixpkgs.nixlore.dev>
References: <442910@nixpkgs.nixlore.dev> <442910.patch.92e88666c246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442910#discussion_r2349176943
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
> @@ -60,16 +335,246 @@ in
> [...]
> +        vendor = "sha256-Wm1dmaIYdH/MNwyRNc2zt1usolxMrV613sBB9UZK5eo=";
> +      };
> +      viewer = {
> +        src = "sha256-blGc7cFIdvAU6a6+Cm3D02s5Q0QAZ5LNbaXc13Zxbuk=";
> +        npmDeps = "sha256-re4NIwRkO32XH7x1eI1MyC9yw1gctkbQU00terJeVnA=";
> +        vendor = "sha256-n3OFunMgG6iDY8Vd3kJFhMhA30aAMgTLNTiwpP/uDKs=";
> +      };
> +    };

What's the strategy for keeping these up-to-date?
