From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh-review-conductor: init at 1.3.0
Date: Fri, 24 Apr 2026 14:41:44 +0000
Message-ID: <480733.rc3138429997@nixpkgs.nixlore.dev>
In-Reply-To: <480733@nixpkgs.nixlore.dev>
References: <480733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480733#discussion_r3138429997
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/gh-prreview/package.nix b/pkgs/by-name/gh/gh-prreview/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    "-s"
> +    "-w"
> +    "-X github.com/chmouel/gh-prreview/cmd.version=${finalAttrs.version}"
> +  ];
> +
> +  # Tests require GitHub authentication and network access
> +  doCheck = false;
> +

```suggestion

  __structuredAttrs = true;

```
