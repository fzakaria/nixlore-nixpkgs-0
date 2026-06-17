From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leetsolve: init at 1.2.0
Date: Wed, 17 Jun 2026 20:21:49 +0000
Message-ID: <529659.rc3431199301@nixpkgs.nixlore.dev>
In-Reply-To: <529659.patch.96ddb72fc7fc@nixpkgs.nixlore.dev>
References: <529659@nixpkgs.nixlore.dev> <529659.patch.96ddb72fc7fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529659#discussion_r3431199301
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/leetsolv/package.nix b/pkgs/by-name/le/leetsolv/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  doInstallCheck = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Spaced repetition CLI for DSA and LeetCode";
> +    homepage = "https://github.com/eannchen/leetsolv";
> +    changelog = "https://github.com/eannchen/leetsolv/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/eannchen/leetsolv/releases/tag/${finalAttrs.src.tag}";
```
