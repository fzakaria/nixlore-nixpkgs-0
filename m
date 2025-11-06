From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tfctl: init at 0.16.5
Date: Thu, 06 Nov 2025 15:18:22 +0000
Message-ID: <447549.rc2499402136@nixpkgs.nixlore.dev>
In-Reply-To: <447549.rc2487684630@nixpkgs.nixlore.dev>
References: <447549@nixpkgs.nixlore.dev> <447549.rc2487684630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447549#discussion_r2499402136
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tf/tfctl/package.nix b/pkgs/by-name/tf/tfctl/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    "-X main.BuildSHA=${finalAttrs.src.rev}"
> +    "-X main.BuildVersion=${finalAttrs.version}"
> +  ];
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +  buildInputs = [ kubectl ];
> +
> +  patchPhase = ''

You linked something else
