From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] defold: init at 1.14.2
Date: Fri, 20 Nov 2026 15:30:47 +0000
Message-ID: <459070.rc4644300658@nixpkgs.nixlore.dev>
In-Reply-To: <459070.patch.af7cd7ce1552@nixpkgs.nixlore.dev>
References: <459070@nixpkgs.nixlore.dev> <459070.patch.af7cd7ce1552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459070#discussion_r4644300658
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261120153047.Mm7c3kHM1m0CzNTz_PwzdGuwxtqkenpB53CFNygZrgw@z>

> diff --git a/pkgs/by-name/de/defold/package.nix b/pkgs/by-name/de/defold/package.nix
> @@ -0,0 +1,194 @@
> [...]
> +    platforms = [ "x86_64-linux" ];
> +    mainProgram = "defold";
> +  };
> +}).overrideAttrs
> +  (_: {
> +    strictDeps = true;
> +    __structuredAttrs = true;
> +  })

Can this be refactored so we're not using overrideAttrs?
