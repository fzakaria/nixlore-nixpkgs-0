From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/affine-server: init
Date: Mon, 19 Oct 2026 21:48:39 +0000
Message-ID: <573013.rc4319218879@nixpkgs.nixlore.dev>
In-Reply-To: <573013.patch.3747bad38151@nixpkgs.nixlore.dev>
References: <573013@nixpkgs.nixlore.dev> <573013.patch.3747bad38151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573013#discussion_r4319218879
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/af/affine-server/package.nix b/pkgs/by-name/af/affine-server/package.nix
> @@ -0,0 +1,252 @@
> [...]
> +    version = "4.18.0";
> +    src = pkgs.fetchFromGitHub {
> +      owner = "yarnpkg";
> +      repo = "berry";
> +      tag = "@yarnpkg/cli/4.18.0";
> +      hash = "sha256-pO89wh17cW9/RGKjo70yiefr+9nlJAQs4ZEdUnzdgQM=";
> +    };
> +  });

```suggestion
```
`yarn-berry_4` on master is already 4.18.1
