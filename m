From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thumbor: init at 7.7.7
Date: Mon, 15 Sep 2025 06:50:28 +0000
Message-ID: <442841.rc2348030185@nixpkgs.nixlore.dev>
In-Reply-To: <442841.patch.3e5ebb749443@nixpkgs.nixlore.dev>
References: <442841@nixpkgs.nixlore.dev> <442841.patch.3e5ebb749443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442841#discussion_r2348030185
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/thumbor/package.nix b/pkgs/by-name/th/thumbor/package.nix
> @@ -0,0 +1,118 @@
> [...]
> +  ];
> +
> +  passthru.tests = {
> +    inherit (nixosTests) thumbor;
> +  };
> +
> +  meta = {
> +    description = "Thumbor is an open-source photo thumbnail service by globo.com";

```suggestion
    description = "Open-source photo thumbnail service by globo.com";
```
