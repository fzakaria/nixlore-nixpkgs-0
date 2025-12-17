From: "HHR2020" <HHR2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gwq: init at 0.1.1
Date: Wed, 17 Dec 2025 15:23:10 +0000
Message-ID: <465521.rc2627499302@nixpkgs.nixlore.dev>
In-Reply-To: <465521.patch.0c5164d8f4e7@nixpkgs.nixlore.dev>
References: <465521@nixpkgs.nixlore.dev> <465521.patch.0c5164d8f4e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465521#discussion_r2627499302
X-GitHub-Login: HHR2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gw/gwq/package.nix b/pkgs/by-name/gw/gwq/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Git worktree manager with fuzzy finder interface";
> +    homepage = "https://github.com/d-kuro/gwq";
> +    changelog = "https://github.com/d-kuro/gwq/releases/tag/v${version}";
> +    license = lib.licenses.asl20;
> +    mainProgram = "gwq";

```suggestion
    mainProgram = "gwq";
    maintainers = with lib.maintainers; [ <your username> ]
```
Add yourself as a maintainer. (If you are not a maintainer, you can follow [the readme](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md#how-to-become-a-maintainer) and add a commit that add yourself in `maintainer-list.nix` before this commit)
