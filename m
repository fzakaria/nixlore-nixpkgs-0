From: "tahuffman1s" <tahuffman1s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] durdraw: init at 0.30.1
Date: Wed, 07 Oct 2026 20:16:04 +0000
Message-ID: <566366.rc4211519744@nixpkgs.nixlore.dev>
In-Reply-To: <566366.rc4209119726@nixpkgs.nixlore.dev>
References: <566366@nixpkgs.nixlore.dev> <566366.rc4209119726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566366#discussion_r4211519744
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

   So should I change:
   `install -Dm644 durdraw.ini -t $out/share/doc/durdraw` to `install -Dm644 durdraw.ini.example -t $out/share/doc/durdraw`?
   
   Or should I change it to `install -Dm644 durdraw.ini.example -t $out/share/durdraw`
