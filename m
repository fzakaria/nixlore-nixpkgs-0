From: "rinx" <rinx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regal: 0.37.0 -> 0.38.1
Date: Sun, 18 Jan 2026 03:20:52 +0000
Message-ID: <479041.r3675194571@nixpkgs.nixlore.dev>
In-Reply-To: <479041@nixpkgs.nixlore.dev>
References: <479041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479041#pullrequestreview-3675194571
X-GitHub-Login: rinx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I've tried to rebuild it. There's no problem.

```bash
❯ nix build 'github:r-ryantm/nixpkgs/b80966d05af7f19d2cf633015bc4ba860a7627a1#regal'

❯ ./result/bin/regal version
Version:       0.38.1
Go Version:    go1.25.5
OPA Version:   1.12.2
Platform:      darwin/arm64
Commit:        0.38.1
Timestamp:     unknown
Installed via: unknown
```

Reviewed-by: rinx <rinx@users.noreply.github.com>
