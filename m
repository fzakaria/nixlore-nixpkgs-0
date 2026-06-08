From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ttnn-visualizer: init 0.88.0
Date: Mon, 08 Jun 2026 19:21:55 +0000
Message-ID: <529591.rc3375782793@nixpkgs.nixlore.dev>
In-Reply-To: <529591.patch.c49e8d5ec1c1@nixpkgs.nixlore.dev>
References: <529591@nixpkgs.nixlore.dev> <529591.patch.c49e8d5ec1c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529591#discussion_r3375782793
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/ttnn-visualizer/package.nix b/pkgs/by-name/tt/ttnn-visualizer/package.nix
> @@ -0,0 +1,233 @@
> [...]
> +    '')
> +  ];
> +  meta = {
> +    description = "Tool for visualizing and analyzing TT-NN model execution";
> +    homepage = "https://github.com/tenstorrent/ttnn-visualizer";
> +    license = lib.licenses.asl20;
> +    mainProgram = "ttnn-visualizer";
> +    maintainers = with lib.maintainers; [ mert-kurttutan ];

You must add yourself first in the maintainer list. See https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md#how-to-become-a-maintainer
