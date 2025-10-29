From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-webring: init at 2024-12-18, nixos/go-webring: init module
Date: Wed, 29 Oct 2025 15:45:32 +0000
Message-ID: <448026.rc2473917400@nixpkgs.nixlore.dev>
In-Reply-To: <448026.rc2417249514@nixpkgs.nixlore.dev>
References: <448026@nixpkgs.nixlore.dev> <448026.rc2417249514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448026#discussion_r2473917400
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/go-webring.nix b/nixos/modules/services/web-apps/go-webring.nix
> @@ -0,0 +1,144 @@
> [...]
> +            }
> +        '';
> +        User = "go-webring";
> +        DynamicUser = true;
> +        RuntimeDirectory = "go-webring";
> +        WorkingDirectory = "/var/lib/go-webring";
> +        StateDirectory = "go-webring";
> +        RuntimeDirectoryMode = "0750";

yes. it writes the validation.log to `/var/lib/go-webring`
