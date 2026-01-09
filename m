From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klaro: init at 1.0.1
Date: Fri, 09 Jan 2026 23:26:01 +0000
Message-ID: <478391.rc2677932586@nixpkgs.nixlore.dev>
In-Reply-To: <478391.patch.8547f6113cb4@nixpkgs.nixlore.dev>
References: <478391@nixpkgs.nixlore.dev> <478391.patch.8547f6113cb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478391#discussion_r2677932586
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kl/klaro/package.nix b/pkgs/by-name/kl/klaro/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +  fetchFromGitHub,
> +  cmake,
> +  ninja,
> +  qt6,
> +  kdePackages,
> +  nix-update-script,
> +  translate-shell,
> +  ...

```suggestion
```
I don't think this is necessary here :)
