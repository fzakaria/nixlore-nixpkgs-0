From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wsl2-ssh-agent: init at 0.9.6
Date: Sat, 27 Sep 2025 16:04:18 +0000
Message-ID: <444409.rc2384228064@nixpkgs.nixlore.dev>
In-Reply-To: <444409.rc2384219152@nixpkgs.nixlore.dev>
References: <444409@nixpkgs.nixlore.dev> <444409.rc2384219152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444409#discussion_r2384228064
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

For simple packages and version schemes it is not required but still preferred, so tools like nix-update and maintainers/scripts/update.nix can work automatically
