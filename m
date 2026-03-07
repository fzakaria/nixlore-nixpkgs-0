From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] worktrunk: init at 0.29.0
Date: Sat, 07 Mar 2026 13:13:38 +0000
Message-ID: <496607.rc2899714938@nixpkgs.nixlore.dev>
In-Reply-To: <496607.patch.1cf2ec386732@nixpkgs.nixlore.dev>
References: <496607@nixpkgs.nixlore.dev> <496607.patch.1cf2ec386732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496607#discussion_r2899714938
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/worktrunk/package.nix b/pkgs/by-name/wo/worktrunk/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +    changelog = "https://github.com/max-sixty/worktrunk/blob/v${finalAttrs.version}/CHANGELOG.md";
> +    license = with lib.licenses; [
> +      mit
> +      asl20
> +    ];
> +    mainProgram = "wt";
> +    maintainers = with lib.maintainers; [ siriobalmelli ];
> +  };

```suggestion
  meta = {
    description = "Git worktree manager for parallel AI agent workflows";
    longDescription = ''
      worktrunk wraps git worktree with a simpler interface and integrates with
      AI coding tools like Claude Code, Cursor, and Aider.
    '';
    homepage = "https://worktrunk.dev/";
    changelog = "https://github.com/max-sixty/worktrunk/blob/v${finalAttrs.version}/CHANGELOG.md";
    license = with lib.licenses; [
      mit
      asl20
    ];
    platforms = lib.platforms.unix;
    mainProgram = "wt";
    maintainers = with lib.maintainers; [ siriobalmelli ];
  };
```
