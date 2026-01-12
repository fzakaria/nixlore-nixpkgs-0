From: "rinx" <rinx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regal: 0.37.0 -> 0.38.1
Date: Mon, 12 Jan 2026 00:55:59 +0000
Message-ID: <479041.r3648902277@nixpkgs.nixlore.dev>
In-Reply-To: <479041@nixpkgs.nixlore.dev>
References: <479041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479041#pullrequestreview-3648902277
X-GitHub-Login: rinx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

I tested it on aarch64-darwin.

```bash
❯ nix build 'github:r-ryantm/nixpkgs/fcfee495fb6196c4f56217e4bb431b03a6eabdfd#regal'

❯ ./result/bin/regal version         
Version:       0.38.0
Go Version:    go1.25.5
OPA Version:   1.12.2
Platform:      darwin/arm64
Commit:        0.38.0
Timestamp:     unknown
Installed via: unknown
```

Reviewed-by: rinx <rinx@users.noreply.github.com>
