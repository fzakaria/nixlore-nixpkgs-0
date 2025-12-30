From: "Smephite" <Smephite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nylon-wg: init
Date: Tue, 30 Dec 2025 13:12:15 +0000
Message-ID: <454600.rc2652984991@nixpkgs.nixlore.dev>
In-Reply-To: <454600.rc2651911095@nixpkgs.nixlore.dev>
References: <454600@nixpkgs.nixlore.dev> <454600.rc2651911095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454600#discussion_r2652984991
X-GitHub-Login: Smephite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nylon-wg.nix b/nixos/modules/services/networking/nylon-wg.nix
> @@ -0,0 +1,126 @@
> [...]
> +          sh = lib.getExe' pkgs.bash "sh";
> +          cat = lib.getExe' pkgs.coreutils "cat";
> +          echo = lib.getExe' pkgs.coreutils "echo";
> +          rm = lib.getExe' pkgs.coreutils "rm";
> +          keyLine = ''${echo} -en "\nkey: " && ${cat} ${cfg.node.key}'';
> +        in
> +        {
> +          RuntimeDirectory = "nylon-wg";

Good catch, fixed.
Thanks!
