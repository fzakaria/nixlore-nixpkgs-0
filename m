From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wooz: init at 0-unstable-2025-10-08
Date: Sat, 25 Oct 2025 02:09:48 +0000
Message-ID: <454447.rc2462351374@nixpkgs.nixlore.dev>
In-Reply-To: <454447.patch.7313e8486ff7@nixpkgs.nixlore.dev>
References: <454447@nixpkgs.nixlore.dev> <454447.patch.7313e8486ff7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454447#discussion_r2462351374
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/wooz/package.nix b/pkgs/by-name/wo/wooz/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    wayland-protocols
> +  ];
> +
> +  meta = with lib; {
> +    description = "Zoom / magnifier utility for wayland compositors";
> +    homepage = "https://github.com/negrel/wooz";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ samuela ];

```suggestion
    maintainers = with lib.maintainers; [ samuela ];
```
