From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pint: init at 0.87.0
Date: Tue, 21 Jul 2026 22:40:10 +0000
Message-ID: <542305.rc3626187187@nixpkgs.nixlore.dev>
In-Reply-To: <542305.patch.94036a5f25c8@nixpkgs.nixlore.dev>
References: <542305@nixpkgs.nixlore.dev> <542305.patch.94036a5f25c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542305#discussion_r3626187187
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pint/package.nix b/pkgs/by-name/pi/pint/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    "-X=main.commit=${finalAttrs.src.rev}"
> +  ];
> +
> +  nativeCheckInputs = [
> +    curl # hits local server
> +    git # creates local repo
> +    perl # processes some output with perl
> +  ];

```suggestion
  ];
  
  __darwinAllowLocalNetworking = true;
```
This *might* fix the Darwin build.
