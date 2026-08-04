From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-runner: 1.9.1 -> 1.9.3
Date: Tue, 04 Aug 2026 11:52:20 +0000
Message-ID: <548911.r4853936501@nixpkgs.nixlore.dev>
In-Reply-To: <548911@nixpkgs.nixlore.dev>
References: <548911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548911#pullrequestreview-4853936501
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I ran

```sh
killall dart:vscode_run
pkill runner
/nix/store/p0hh9fkk6zyx222v63yb54s04xjkzcdn-vscode-runner-1.9.3/bin/vscode_runner
```

And it still work !

@NixOS/nixpkgs-merge-bot merge

Reviewed-by: pinage404 <pinage404@users.noreply.github.com>
