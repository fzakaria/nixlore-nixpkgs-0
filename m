From: "tahuffman1s" <tahuffman1s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] durdraw: init at 0.30.1
Date: Wed, 07 Oct 2026 17:01:07 +0000
Message-ID: <566366.rc4209626270@nixpkgs.nixlore.dev>
In-Reply-To: <566366.rc4209119726@nixpkgs.nixlore.dev>
References: <566366@nixpkgs.nixlore.dev> <566366.rc4209119726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566366#discussion_r4209626270
X-GitHub-Login: tahuffman1s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/durdraw/package.nix b/pkgs/by-name/du/durdraw/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +    (lib.makeBinPath [
> +      ansilove
> +      fastfetch
> +    ])
> +  ];
> +
> +  postInstall = ''
> +    install -Dm644 durdraw.ini -t $out/share/durdraw

From what I can tell is that it is a common convention in upstream. I removed the themes, as durdraw checks a different folder and the same themes are built in to the project. So to avoid duplicating the themes I removed that one.
