From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] treewide: drop simple `x86_64-darwin` mentions
Date: Mon, 13 Jul 2026 19:20:26 +0000
Message-ID: <541145.rc3573500504@nixpkgs.nixlore.dev>
In-Reply-To: <541145.patch.fdb820602ba4@nixpkgs.nixlore.dev>
References: <541145@nixpkgs.nixlore.dev> <541145.patch.fdb820602ba4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541145#discussion_r3573500504
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/docker-machine/hyperkit.nix b/pkgs/applications/networking/cluster/docker-machine/hyperkit.nix
> @@ -30,6 +30,6 @@ buildGoModule rec {
>      description = "HyperKit driver for docker-machine";
>      license = lib.licenses.asl20;
>      maintainers = with lib.maintainers; [ atkinschang ];
> -    platforms = [ "x86_64-darwin" ];
> +    platforms = [ ];

Can be dropped? Or is that done in the follow-up?
