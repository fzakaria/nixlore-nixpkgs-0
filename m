From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bifroest: init at 1.0.0, nixos/bifroest: init
Date: Mon, 07 Dec 2026 15:51:09 +0000
Message-ID: <585575.rc4827920713@nixpkgs.nixlore.dev>
In-Reply-To: <585575.r6224516939@nixpkgs.nixlore.dev>
References: <585575@nixpkgs.nixlore.dev> <585575.r6224516939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585575#discussion_r4827920713
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207155109.8tuafjFmM21XKYfWwhyqBJwABvBsujgpW2Sx34yUalY@z>

> diff --git a/pkgs/by-name/bi/bifroest/package.nix b/pkgs/by-name/bi/bifroest/package.nix
> @@ -0,0 +1,145 @@
> [...]
> +
> +  # TODO: tests if at all possible.
> +  doCheck = false;
> +
> +  # Handled by the build phase.
> +  dontInstall = true;
> +
> +  doInstallCheck = false;

re-enable this
