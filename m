From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deadlock-mod-manager: init at 0.10.1
Date: Wed, 29 Oct 2025 12:52:06 +0000
Message-ID: <456702.rc2472904598@nixpkgs.nixlore.dev>
In-Reply-To: <456702.rc2472873807@nixpkgs.nixlore.dev>
References: <456702@nixpkgs.nixlore.dev> <456702.rc2472873807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456702#discussion_r2472904598
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deadlock-modmanager/package.nix b/pkgs/by-name/de/deadlock-modmanager/package.nix
> @@ -0,0 +1,181 @@
> [...]
> +      categories = [
> +        "Utility"
> +        "Game"
> +      ];
> +    })
> +  ];
> +
> +  doCheck = false;

I've been working on this thing for so long I literally do not remember why its there
