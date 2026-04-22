From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcx: init at 0.2.7
Date: Wed, 22 Apr 2026 21:06:38 +0000
Message-ID: <510670.rc3126917901@nixpkgs.nixlore.dev>
In-Reply-To: <510670.rc3126714593@nixpkgs.nixlore.dev>
References: <510670@nixpkgs.nixlore.dev> <510670.rc3126714593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510670#discussion_r3126917901
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gc/gcx/package.nix b/pkgs/by-name/gc/gcx/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    "-s"
> +    "-w"
> +    "-X=main.version=${finalAttrs.version}"
> +    "-X=main.commit=${finalAttrs.src.rev}"
> +    "-X=main.date=1970-01-01T00:00:00Z"
> +  ];
> +
> +  __structuredAttrs = true;

its required in nixpkgs now and enforced by CI
