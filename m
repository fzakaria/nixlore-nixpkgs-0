From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solidtime-desktop: init at 0.0.42
Date: Thu, 24 Jul 2025 09:02:33 +0000
Message-ID: <426985.rc2227910363@nixpkgs.nixlore.dev>
In-Reply-To: <426985.patch.036b6bcfb0e6@nixpkgs.nixlore.dev>
References: <426985@nixpkgs.nixlore.dev> <426985.patch.036b6bcfb0e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426985#discussion_r2227910363
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/solidtime-desktop/package.nix b/pkgs/by-name/so/solidtime-desktop/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +    homepage = "https://github.com/solidtime-io/solidtime-desktop";
> +    changelog = "https://github.com/solidtime-io/solidtime-desktop/releases/tag/${src.tag}";
> +    license = lib.licenses.agpl3Only;
> +    mainProgram = "solidtime-desktop";
> +    maintainers = with lib.maintainers; [ hensoko ];
> +    platforms = lib.platforms.linux;
> +  };
> +}

```suggestion
})
```
