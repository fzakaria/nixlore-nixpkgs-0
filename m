From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openlinkhub: init
Date: Fri, 03 Oct 2025 04:03:56 +0000
Message-ID: <447973.rc2400719531@nixpkgs.nixlore.dev>
In-Reply-To: <447973.patch.c03d52ef9950@nixpkgs.nixlore.dev>
References: <447973@nixpkgs.nixlore.dev> <447973.patch.c03d52ef9950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447973#discussion_r2400719531
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/openlinkhub.nix b/nixos/modules/programs/openlinkhub.nix
> @@ -0,0 +1,58 @@
> [...]
> +            cp -r ${pkg}/share/OpenLinkHub/$dir .
> +            chmod -R u+w $dir
> +          fi
> +        done
> +        ${lib.getExe pkg}
> +      '';
> +      reload = "kill -s HUB $MAINPID";
> +      path = [ pkgs.pciutils ];

Is there a reason why this isn't already available to the package?
