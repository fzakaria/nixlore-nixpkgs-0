From: "tahuffman1s" <tahuffman1s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] durdraw: init at 0.30.1
Date: Tue, 06 Oct 2026 18:01:41 +0000
Message-ID: <566366.rc4198780552@nixpkgs.nixlore.dev>
In-Reply-To: <566366.rc4197641232@nixpkgs.nixlore.dev>
References: <566366@nixpkgs.nixlore.dev> <566366.rc4197641232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566366#discussion_r4198780552
X-GitHub-Login: tahuffman1s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/durdraw/package.nix b/pkgs/by-name/du/durdraw/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  ];
> +
> +  postInstall = ''
> +    install -Dm644 durdraw.ini -t $out/share/durdraw
> +    cp -r themes examples $out/share/durdraw/
> +  '';
> +
> +  nativeCheckInputs = [ python3Packages.pytestCheckHook ];

I removed the pytest line
