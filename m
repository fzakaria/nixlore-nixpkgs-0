From: "Lunkentuss" <Lunkentuss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tfctl: init at 0.16.5
Date: Mon, 03 Nov 2025 20:30:27 +0000
Message-ID: <447549.rc2487773029@nixpkgs.nixlore.dev>
In-Reply-To: <447549.rc2487684630@nixpkgs.nixlore.dev>
References: <447549@nixpkgs.nixlore.dev> <447549.rc2487684630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447549#discussion_r2487773029
X-GitHub-Login: Lunkentuss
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

475868b7b25adeac2b990afa9fb52f004a5c62fc
