From: "KevinEdry" <KevinEdry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beads: init at 0.27.2
Date: Tue, 02 Dec 2025 16:48:51 +0000
Message-ID: <464143.rc2582034548@nixpkgs.nixlore.dev>
In-Reply-To: <464143.rc2579618577@nixpkgs.nixlore.dev>
References: <464143@nixpkgs.nixlore.dev> <464143.rc2579618577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464143#discussion_r2582034548
X-GitHub-Login: KevinEdry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beads/package.nix b/pkgs/by-name/be/beads/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  ];
> +
> +  nativeCheckInputs = [ gitMinimal ];
> +
> +  preCheck = ''
> +    export PATH="$out/bin:$PATH"
> +  '';
> +

added
