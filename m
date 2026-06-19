From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ttnn-visualizer: init 0.88.0
Date: Fri, 19 Jun 2026 19:45:47 +0000
Message-ID: <529591.rc3444322657@nixpkgs.nixlore.dev>
In-Reply-To: <529591.patch.c49e8d5ec1c1@nixpkgs.nixlore.dev>
References: <529591@nixpkgs.nixlore.dev> <529591.patch.c49e8d5ec1c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529591#discussion_r3444322657
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/ttnn-visualizer/package.nix b/pkgs/by-name/tt/ttnn-visualizer/package.nix
> @@ -0,0 +1,223 @@
> [...]
> +      description = "Tool for visualizing and analyzing TT-NN model execution";
> +      homepage = "https://github.com/tenstorrent/ttnn-visualizer";
> +      license = lib.licenses.asl20;
> +      mainProgram = "ttnn-visualizer";
> +      maintainers = with lib.maintainers; [ mert-kurttutan ];
> +      platforms = lib.platforms.linux;
> +    };
> +  })

I think we can fold this all in a way that is clean with `finalAttrs:` to allow for proper overlaying.
