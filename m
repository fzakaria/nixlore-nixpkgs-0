From: "KristijanZic" <KristijanZic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dart_frog_cli: init at 1.2.14
Date: Fri, 06 Mar 2026 05:59:07 +0000
Message-ID: <491078.rc2893999787@nixpkgs.nixlore.dev>
In-Reply-To: <491078.rc2893246975@nixpkgs.nixlore.dev>
References: <491078@nixpkgs.nixlore.dev> <491078.rc2893246975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491078#discussion_r2893999787
X-GitHub-Login: KristijanZic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/dart_frog_cli/update.nix b/pkgs/by-name/da/dart_frog_cli/update.nix
> @@ -0,0 +1,64 @@
> [...]
> +  writeShellApplication,
> +  common-updater-scripts,
> +  nix-update,
> +  yq-go,
> +  dart,
> +  nix,
> +}:
> +let

I'm hesitant to do this :/. I find it much clearer and consistent the way it is. So I'm basically containing the inconsistencies between scripts only to the let-in block. It's way easier for me to maintain. If I ever drop the maintainership I'm sure somebody else will change it to whatever they find better.
