From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fosrl-olm: init at 1.0.0
Date: Thu, 31 Jul 2025 00:59:33 +0000
Message-ID: <429561.rc2244130478@nixpkgs.nixlore.dev>
In-Reply-To: <429561.rc2243517397@nixpkgs.nixlore.dev>
References: <429561@nixpkgs.nixlore.dev> <429561.rc2243517397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429561#discussion_r2244130478
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/fosrl-olm/package.nix b/pkgs/by-name/fo/fosrl-olm/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +  ];
> +
> +  doInstallCheck = true;
> +

This is unnecessary for projects hosted on GitHub. `nixpkgs-update` will check for updates regardless of the update script being on the derivation.
