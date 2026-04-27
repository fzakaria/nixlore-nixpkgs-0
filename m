From: "rinx" <rinx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regal: 0.39.0 -> 0.40.0
Date: Mon, 27 Apr 2026 01:28:04 +0000
Message-ID: <513621.r4177786044@nixpkgs.nixlore.dev>
In-Reply-To: <513621@nixpkgs.nixlore.dev>
References: <513621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513621#pullrequestreview-4177786044
X-GitHub-Login: rinx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

tested on aarch64-linux

```bash
❯ nix build github:r-ryantm/nixpkgs/1495b1478840194fb1a68f5a3f1afd28d1ad30c9#regal

❯ ./result/bin/regal version         
Version:       0.40.0
Go Version:    go1.26.2
OPA Version:   1.15.2
Platform:      linux/arm64
Commit:        0.40.0
Timestamp:     unknown
Installed via: unknown
```

LGTM

Reviewed-by: rinx <rinx@users.noreply.github.com>
