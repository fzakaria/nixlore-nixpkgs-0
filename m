From: "aaravrav" <aaravrav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fantasy-map-generator: init at 1.154.0
Date: Fri, 18 Sep 2026 09:57:40 +0000
Message-ID: <561835.rc4045710194@nixpkgs.nixlore.dev>
In-Reply-To: <561835.patch.bfe226d1ba1d@nixpkgs.nixlore.dev>
References: <561835@nixpkgs.nixlore.dev> <561835.patch.bfe226d1ba1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561835#discussion_r4045710194
X-GitHub-Login: aaravrav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fantasy-map-generator/package.nix b/pkgs/by-name/fa/fantasy-map-generator/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +      ];
> +    })
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Web application that helps fantasy writers, game masters and cartographers create and edit fantasy maps";

```suggestion
    description = "Web application that helps fantasy writers, game masters, and cartographers create and edit fantasy maps";
```
more accurate to the original description, just a nitpick
