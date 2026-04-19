From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] skypilot: 0.8.1 -> 0.12.0
Date: Sun, 19 Apr 2026 23:15:43 +0000
Message-ID: <511582.rc3107665551@nixpkgs.nixlore.dev>
In-Reply-To: <511582.rc3107653821@nixpkgs.nixlore.dev>
References: <511582@nixpkgs.nixlore.dev> <511582.rc3107653821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511582#discussion_r3107665551
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/skypilot/package.nix b/pkgs/by-name/sk/skypilot/package.nix
> @@ -1,48 +1,240 @@
> [...]
> +      setproctitle
> +      sqlalchemy
> +      sqlalchemy-adapter
> +      tabulate
> +      types-paramiko
> +      typing-extensions
> +      uvicorn
> +      wheel

Hmm, I think yes [c.f](https://github.com/skypilot-org/skypilot/blob/520394eb44863e6fc1753afd253a55949743104a/sky/setup_files/dependencies.py#L15), without it this related [utils](https://github.com/skypilot-org/skypilot/blob/master/sky/backends/wheel_utils.py) would fail on cluster I assume.
