From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitfetch: init at 1.2.1
Date: Sat, 25 Oct 2025 01:37:00 +0000
Message-ID: <454978.rc2462335804@nixpkgs.nixlore.dev>
In-Reply-To: <454978.patch.6c8c69dd58b7@nixpkgs.nixlore.dev>
References: <454978@nixpkgs.nixlore.dev> <454978.patch.6c8c69dd58b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454978#discussion_r2462335804
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitfetch/package.nix b/pkgs/by-name/gi/gitfetch/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +      ]
> +    }"
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A neofetch-style CLI tool for git provider statistics";

```suggestion
    description = "Neofetch-style CLI tool for git provider statistics";
```
