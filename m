From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bum: init at 2.3
Date: Thu, 23 Jul 2026 20:57:37 +0000
Message-ID: <504310.rc3641346770@nixpkgs.nixlore.dev>
In-Reply-To: <504310.patch.74f1982916b4@nixpkgs.nixlore.dev>
References: <504310@nixpkgs.nixlore.dev> <504310.patch.74f1982916b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504310#discussion_r3641346770
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bum/package.nix b/pkgs/by-name/bu/bum/package.nix
> @@ -0,0 +1,41 @@
> +{
> +  autoreconfHook,
> +  fetchFromGitea,
> +  gitMinimal,

```suggestion
  gitMinimal,
  git-extras,
```
You need `git-extras` because the script in `$out/bin/git-add-resuse-license` calls `git root`.
