From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aurral: init at 2.8.0
Date: Mon, 07 Sep 2026 03:45:22 +0000
Message-ID: <552984.rc3946396809@nixpkgs.nixlore.dev>
In-Reply-To: <552984.rc3938579912@nixpkgs.nixlore.dev>
References: <552984@nixpkgs.nixlore.dev> <552984.rc3938579912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552984#discussion_r3946396809
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/aurral.nix b/nixos/modules/services/misc/aurral.nix
> @@ -0,0 +1,177 @@
> [...]
> +        Type = "simple";
> +        ExecStart = lib.getExe cfg.package;
> +        Restart = "on-failure";
> +        User = cfg.user;
> +        Group = cfg.group;
> +        EnvironmentFile = lib.mkIf (cfg.environmentFile != null) cfg.environmentFile;
> +        StateDirectory = "aurral";
> +        WorkingDirectory = "/var/lib/aurral";

I revoke this for now. Let's leave it to post-merge.
