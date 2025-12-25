From: "lenianiva" <lenianiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] concourse: init at 7.14.2
Date: Thu, 25 Dec 2025 18:04:55 +0000
Message-ID: <440052.rc2647196602@nixpkgs.nixlore.dev>
In-Reply-To: <440052.rc2646950356@nixpkgs.nixlore.dev>
References: <440052@nixpkgs.nixlore.dev> <440052.rc2646950356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440052#discussion_r2647196602
X-GitHub-Login: lenianiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/concourse/update-script.nix b/pkgs/by-name/co/concourse/update-script.nix
> @@ -0,0 +1,51 @@
> [...]
> +  nix-update,
> +  elm2nix,
> +  nixfmt,
> +  writeShellScript,
> +  jq,
> +}:
> +
> +writeShellScript "update-concourse" ''

If this is just a shell script, the user would have to install elm2nix. The user is free of this hassle if the script is packaged along with its dependencies.
