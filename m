From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-runner: 1.9.0 -> 1.9.1
Date: Sat, 20 Jun 2026 13:25:06 +0000
Message-ID: <533602.r4537671673@nixpkgs.nixlore.dev>
In-Reply-To: <533602@nixpkgs.nixlore.dev>
References: <533602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533602#pullrequestreview-4537671673
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I ran :

```sh
killall vscode_runner
pkill krunner
/nix/store/rad1c8ajs3c8pd49sxhi28nigfbf9sl3-vscode-runner-1.9.1/bin/vscode_runner
```

And ran Krunner searching a VSCode project

It worked

Reviewed-by: pinage404 <pinage404@users.noreply.github.com>
