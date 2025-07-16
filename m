From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hatchet: init at 0.6.0
Date: Wed, 16 Jul 2025 09:17:57 +0000
Message-ID: <425716.rc2209770205@nixpkgs.nixlore.dev>
In-Reply-To: <425716.patch.5a0333fc63e9@nixpkgs.nixlore.dev>
References: <425716@nixpkgs.nixlore.dev> <425716.patch.5a0333fc63e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425716#discussion_r2209770205
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hatchet/package.nix b/pkgs/by-name/ha/hatchet/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    tests.version = testers.testVersion {
> +      package = hatchet;
> +      version = "v${version}";
> +    };
> +  };
> +
> +  meta = {
> +    homepage = "https://github.com/simagix/hatchet";

There's a great changelog in release messages
```suggestion
    homepage = "https://github.com/simagix/hatchet";
    changelog = "https://github.com/simagix/hatchet/releases/tag/${finalAttrs.src.tag}";
```
