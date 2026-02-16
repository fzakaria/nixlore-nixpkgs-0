From: "returntoreality" <returntoreality@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] entire: init at 0.4.4
Date: Mon, 16 Feb 2026 09:19:56 +0000
Message-ID: <490977.rc2811399141@nixpkgs.nixlore.dev>
In-Reply-To: <490977.r3807467263@nixpkgs.nixlore.dev>
References: <490977@nixpkgs.nixlore.dev> <490977.r3807467263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490977#discussion_r2811399141
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/entire-cli/package.nix b/pkgs/by-name/en/entire-cli/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  pname = "entire-cli";
> +  version = "0.4.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "entireio";
> +    repo = "cli";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-Vg0ktRsLooLBqixTyWtAwOnt7lO6RMNcnrOAwtE6U78=";

This is not the right hash, at least not for version 0.4.4 on github right now.
