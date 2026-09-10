From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tea-dash: init at 0.3.7
Date: Thu, 10 Sep 2026 13:01:37 +0000
Message-ID: <558442.rc3979316463@nixpkgs.nixlore.dev>
In-Reply-To: <558442.patch.8cef61c44ebc@nixpkgs.nixlore.dev>
References: <558442@nixpkgs.nixlore.dev> <558442.patch.8cef61c44ebc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558442#discussion_r3979316463
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tea-dash/package.nix b/pkgs/by-name/te/tea-dash/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    updateScript = nix-update-script { };
> +    tests.version = testers.testVersion {
> +      package = finalAttrs.finalPackage;
> +    };
> +  };
> +
> +  meta = {
> +    description = "A gh-dash-style terminal dashboard (TUI) for Gitea & Forgejo — PRs, issues, notifications, Actions runs, and branches. Go + Bubble Tea";

```suggestion
    description = "gh-dash-style terminal dashboard (TUI) for Gitea & Forgejo — PRs, issues, notifications, Actions runs, and branches";
```
