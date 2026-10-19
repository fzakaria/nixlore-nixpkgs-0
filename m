From: "jwygoda" <jwygoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/atlantis: init
Date: Mon, 19 Oct 2026 21:35:04 +0000
Message-ID: <438725.rc4319111651@nixpkgs.nixlore.dev>
In-Reply-To: <438725.rc4316325995@nixpkgs.nixlore.dev>
References: <438725@nixpkgs.nixlore.dev> <438725.rc4316325995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438725#discussion_r4319111651
X-GitHub-Login: jwygoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/atlantis.nix b/nixos/modules/services/web-apps/atlantis.nix
> @@ -0,0 +1,228 @@
> [...]
> +        description = "Atlantis Terraform Pull Request Automation Service";
> +        after = [ "network.target" ];
> +        wants = [ "network.target" ];
> +        wantedBy = [ "multi-user.target" ];
> +        path = [
> +          pkgs.git
> +          pkgs.bash
> +        ]

added to path to support this feature
