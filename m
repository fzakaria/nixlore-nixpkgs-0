From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tetro-tui: init at 3.6.1
Date: Tue, 14 Jul 2026 20:25:59 +0000
Message-ID: <541695.rc3582385466@nixpkgs.nixlore.dev>
In-Reply-To: <541695.patch.3fb03118994a@nixpkgs.nixlore.dev>
References: <541695@nixpkgs.nixlore.dev> <541695.patch.3fb03118994a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541695#discussion_r3582385466
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tetro-tui/package.nix b/pkgs/by-name/te/tetro-tui/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +    hash = "sha256-i/d+i6E0ClMAAjC6zB9Lt26LYEcjvR01MCzGne2EXNQ=";
> +  };
> +
> +  cargoHash = "sha256-LTHokF9T7nRvvzfQWSL9igTHmvV+w40Pm4z/i0y7goA=";
> +
> +  meta = {
> +    description = "Terminal-based tetromino-stacking game";
> +    homepage = "https://github.com/Strophox/tetro-tui";

```suggestion
    homepage = "https://github.com/Strophox/tetro-tui";
    changelog = "https://github.com/Strophox/tetro-tui/blob/${src.tag}/CHANGELOG.md";
```
