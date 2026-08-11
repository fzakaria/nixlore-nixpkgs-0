From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qaul, qauld: init at 2.0.0-rc.6
Date: Tue, 11 Aug 2026 16:20:26 +0000
Message-ID: <549249.rc3759750406@nixpkgs.nixlore.dev>
In-Reply-To: <549249.rc3759109917@nixpkgs.nixlore.dev>
References: <549249@nixpkgs.nixlore.dev> <549249.rc3759109917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549249#discussion_r3759750406
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/qauld.nix b/nixos/tests/qauld.nix
> @@ -0,0 +1,109 @@
> [...]
> +      openFirewall = true;
> +      port = peerPort;
> +    };
> +  };
> +in
> +{
> +  name = "qauld";
> +  meta.maintainers = with lib.maintainers; [ lucasew ] ++ lib.teams.ngi.members;

Extrapolated the nit pattern to the other maintainer things
