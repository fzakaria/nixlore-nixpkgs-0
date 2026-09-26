From: "Macbucheron1" <Macbucheron1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vineflower: init at 1.12.0
Date: Sat, 26 Sep 2026 14:05:16 +0000
Message-ID: <561417.rc4111593010@nixpkgs.nixlore.dev>
In-Reply-To: <561417.rc4111564485@nixpkgs.nixlore.dev>
References: <561417@nixpkgs.nixlore.dev> <561417.rc4111564485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561417#discussion_r4111593010
X-GitHub-Login: Macbucheron1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vineflower/package.nix b/pkgs/by-name/vi/vineflower/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +  ];
> +
> +  mitmCache = gradle_9.fetchDeps {
> +    inherit (finalAttrs) pname;
> +    data = ./deps.json;
> +  };
> +
> +  __darwinAllowLocalNetworking = true; # required by mitm-cache on Darwin

about the comments do i need to have that much comment ? I got review last time and someone told me "we just do that every time".
What do you think ?
