From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wsl2-ssh-agent: init at 0.9.6
Date: Sat, 27 Sep 2025 16:29:20 +0000
Message-ID: <444409.rc2384237484@nixpkgs.nixlore.dev>
In-Reply-To: <444409.rc2384219152@nixpkgs.nixlore.dev>
References: <444409@nixpkgs.nixlore.dev> <444409.rc2384219152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444409#discussion_r2384237484
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ws/wsl2-ssh-agent/package.nix b/pkgs/by-name/ws/wsl2-ssh-agent/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "mame";
> +    repo = pname;
> +    tag = "v${version}";
> +    hash = "sha256-oFlp6EIh32tuqBuLlSjURpl85bzw1HymJplXoGJAM8k=";
> +  };
> +

To try if it works or not run inside nixpkgs repo:

nix-shell -p nix-update
nix-update wsl2-ssh-agent
