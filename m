From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kobweb-cli: init at 0.9.21
Date: Mon, 03 Nov 2025 18:05:01 +0000
Message-ID: <452229.rc2487407050@nixpkgs.nixlore.dev>
In-Reply-To: <452229.patch.e0ebe6d83295@nixpkgs.nixlore.dev>
References: <452229@nixpkgs.nixlore.dev> <452229.patch.e0ebe6d83295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452229#discussion_r2487407050
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/kobweb-cli/package.nix b/pkgs/by-name/ko/kobweb-cli/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    makeWrapper
> +  ];
> +
> +  mitmCache = gradle.fetchDeps {
> +    inherit (finalAttrs) pname;
> +    data = ./deps.json;
> +  };
> +

```suggestion

  strictDeps = true;

```

Still not addressed
