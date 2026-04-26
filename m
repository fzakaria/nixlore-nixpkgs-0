From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Autoswitch virtualenv init
Date: Sun, 26 Apr 2026 17:50:48 +0000
Message-ID: <501136.rc3143888625@nixpkgs.nixlore.dev>
In-Reply-To: <501136.patch.801d8d645b95@nixpkgs.nixlore.dev>
References: <501136@nixpkgs.nixlore.dev> <501136.patch.801d8d645b95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501136#discussion_r3143888625
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autoswitch-virtualenv/package.nix b/pkgs/by-name/au/autoswitch-virtualenv/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  dontBuild = true;
> +  nativeBuildInputs = [ installShellFiles ];
> +  installPhase = ''
> +    install -Dm755 autoswitch_virtualenv.plugin.zsh $out/autoswitch-virtualenv.plugin.zsh
> +  '';
> +
> +  postPatch = ''

Let's put this right below `src`.
