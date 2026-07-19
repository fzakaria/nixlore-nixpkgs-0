From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] statime: init at 0.4.0
Date: Sun, 19 Jul 2026 22:44:33 +0000
Message-ID: <543624.rc3611494320@nixpkgs.nixlore.dev>
In-Reply-To: <543624.patch.4e8a4a131285@nixpkgs.nixlore.dev>
References: <543624@nixpkgs.nixlore.dev> <543624.patch.4e8a4a131285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543624#discussion_r3611494320
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/statime/package.nix b/pkgs/by-name/st/statime/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  cargoHash = "sha256-6/XUyOYmj5g6sO8RXEofHqsM08bUObFO3GoKgG1pyI0=";
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Implementation of the Precision Time Protocol (PTP) in Rust";
> +    homepage = "https://github.com/pendulum-project/statime";
> +    changelog = "https://github.com/pendulum-project/statime/blob/${finalAttrs.src.rev}/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/pendulum-project/statime/blob/${finalAttrs.src.tag}/CHANGELOG.md";
```
