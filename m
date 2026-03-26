From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests: respect meta.hydraPlatforms
Date: Thu, 26 Mar 2026 12:57:14 +0000
Message-ID: <503721.rc2994701124@nixpkgs.nixlore.dev>
In-Reply-To: <503721.patch.ec2c7515b3f2@nixpkgs.nixlore.dev>
References: <503721@nixpkgs.nixlore.dev> <503721.patch.ec2c7515b3f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503721#discussion_r2994701124
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nixos-test-driver/containers.nix b/nixos/tests/nixos-test-driver/containers.nix
> @@ -2,6 +2,7 @@
>  {
>    name = "containers";
>    meta.maintainers = with pkgs.lib.maintainers; [ jfly ];
> +  meta.hydraPlatforms = [ ];

Please include a link to the issue on nixos infra: https://github.com/NixOS/infra/issues/987
