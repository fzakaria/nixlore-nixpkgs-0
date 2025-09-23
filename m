From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jj-pre-push: init at 0.2.1
Date: Tue, 23 Sep 2025 12:53:36 +0000
Message-ID: <445471.rc2372230394@nixpkgs.nixlore.dev>
In-Reply-To: <445471.patch.54d5e924a327@nixpkgs.nixlore.dev>
References: <445471@nixpkgs.nixlore.dev> <445471.patch.54d5e924a327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445471#discussion_r2372230394
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jj/jj-pre-push/package.nix b/pkgs/by-name/jj/jj-pre-push/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [
> +    "jj_pre_push"
> +  ];
> +
> +  meta = {
> +    description = "Run pre-commit.com before `jj git push";

```suggestion
    description = "Run pre-commit.com before `jj git push`";
```
