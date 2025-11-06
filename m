From: "Lunkentuss" <Lunkentuss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tfctl: init at 0.16.5
Date: Thu, 06 Nov 2025 20:15:12 +0000
Message-ID: <447549.rc2500686493@nixpkgs.nixlore.dev>
In-Reply-To: <447549.rc2487684630@nixpkgs.nixlore.dev>
References: <447549@nixpkgs.nixlore.dev> <447549.rc2487684630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447549#discussion_r2500686493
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

Sorry for this: be8cd7a73b0d0a7d4ce9e661b48001d8d2e0f8b2
