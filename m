From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chasquid: init at 1.19.0
Date: Mon, 07 Sep 2026 23:28:46 +0000
Message-ID: <561077.rc3953122557@nixpkgs.nixlore.dev>
In-Reply-To: <561077.patch.8bfe48509402@nixpkgs.nixlore.dev>
References: <561077@nixpkgs.nixlore.dev> <561077.patch.8bfe48509402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561077#discussion_r3953122557
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chasquid/package.nix b/pkgs/by-name/ch/chasquid/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    license = lib.licenses.asl20;
> +    platforms = lib.platforms.linux;
> +    mainProgram = pname;
> +    maintainers = with lib.maintainers; [
> +      ThinkChaos
> +    ];
> +  };
> +}

```suggestion
})
```
