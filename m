From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] cozempic: init at 1.7.1
Date: Thu, 16 Apr 2026 09:29:52 +0000
Message-ID: <510534.rc3092170934@nixpkgs.nixlore.dev>
In-Reply-To: <510534.patch.0ff40c757d85@nixpkgs.nixlore.dev>
References: <510534@nixpkgs.nixlore.dev> <510534.patch.0ff40c757d85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510534#discussion_r3092170934
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cozempic/package.nix b/pkgs/by-name/co/cozempic/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    homepage = "https://github.com/Ruya-AI/cozempic";
> +    changelog = "https://github.com/Ruya-AI/cozempic/releases/tag/v${version}";
> +    license = lib.licenses.mit;
> +    mainProgram = "cozempic";
> +    maintainers = with lib.maintainers; [ junaidtitan ];
> +    platforms = lib.platforms.all;
> +  };
> +}

```suggestion
})
```
