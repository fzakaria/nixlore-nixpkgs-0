From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] projtlauncher: init at 0.0.3
Date: Mon, 15 Dec 2025 19:22:33 +0000
Message-ID: <469082.rc2620556838@nixpkgs.nixlore.dev>
In-Reply-To: <469082.rc2619988253@nixpkgs.nixlore.dev>
References: <469082@nixpkgs.nixlore.dev> <469082.rc2619988253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469082#discussion_r2620556838
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/projtlauncher-unwrapped/package.nix b/pkgs/by-name/pr/projtlauncher-unwrapped/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +  dontWrapQtApps = true;
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = {
> +    description = "ProjT Launcher an free, open-source Minecraft launcher.";

```suggestion
	description = "A free and open-source Minecraft Java launcher";
```
