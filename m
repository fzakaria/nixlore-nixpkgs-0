From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git-igitt: 0.1.21 -> 0.2.0
Date: Mon, 12 Oct 2026 10:40:55 +0000
Message-ID: <573109.r5489603523@nixpkgs.nixlore.dev>
In-Reply-To: <573109@nixpkgs.nixlore.dev>
References: <573109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573109#pullrequestreview-5489603523
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The release add support of `$GIT_DIR` https://github.com/git-bahn/git-igitt/releases/tag/v0.2.0

Using the previous version :

```sh
git-igitt --version
git-igitt 0.1.21
```

When specifying a `$GIT_DIR`, it opens a file explorer to find a repo :

```sh
GIT_DIR="$HOME/Project/mine/blog/.git" git-igitt
```

I built locally `2.0.0` version :

```sh
cd nixpkgs
gh pr checkout 573109
nix-build -A git-igitt
# built /nix/store/85j18f88yk05ckyh6z7i3azflymfvgag-git-igitt-0.2.0
```

When i use the new version, it opens the repo as expected :

```sh
GIT_DIR="$HOME/Project/mine/blog/.git" /nix/store/85j18f88yk05ckyh6z7i3azflymfvgag-git-igitt-0.2.0/bin/git-igitt
```

LGTM

Thanks

@NixOS/nixpkgs-merge-bot merge

Reviewed-by: pinage404 <pinage404@users.noreply.github.com>
