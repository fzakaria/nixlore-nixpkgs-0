From: "rinx" <rinx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regal: 0.41.1 -> 0.42.0
Date: Fri, 17 Jul 2026 02:33:32 +0000
Message-ID: <542681.r4718941322@nixpkgs.nixlore.dev>
In-Reply-To: <542681@nixpkgs.nixlore.dev>
References: <542681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542681#pullrequestreview-4718941322
X-GitHub-Login: rinx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

tested on aarch64-linux

```bash
❯ nix build github:r-ryantm/nixpkgs/7add644c033afec1cb013f143b8c201fc7ecf653#regal

❯ ./result/bin/regal version               
Version:       0.42.0
Go Version:    go1.26.4
OPA Version:   1.18.2
Platform:      linux/arm64
Commit:        0.42.0
Timestamp:     unknown
Installed via: unknown
```

Reviewed-by: rinx <rinx@users.noreply.github.com>
