From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] elm-github-install: finish dropping
Date: Mon, 01 Dec 2025 03:07:09 +0000
Message-ID: <466718.r3523011029@nixpkgs.nixlore.dev>
In-Reply-To: <466718@nixpkgs.nixlore.dev>
References: <466718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466718#pullrequestreview-3523011029
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM; there are no extra files in the release branch:

```
m@nixos-sls-wsl(zsh):~/nixpkgs% gh co 466718               
...
Switched to a new branch 'backport-466711-to-release-25.11'
m@nixos-sls-wsl(zsh):~/nixpkgs% ls -l pkgs/tools/package-management/elm-github-install
ls: cannot access 'pkgs/tools/package-management/elm-github-install': No such file or directory
```

Reviewed-by: mdaniels5757 <mdaniels5757@users.noreply.github.com>
