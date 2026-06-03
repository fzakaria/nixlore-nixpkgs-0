From: "rinx" <rinx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regal: 0.40.0 -> 0.41.1
Date: Wed, 03 Jun 2026 05:07:12 +0000
Message-ID: <527264.r4415602466@nixpkgs.nixlore.dev>
In-Reply-To: <527264@nixpkgs.nixlore.dev>
References: <527264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527264#pullrequestreview-4415602466
X-GitHub-Login: rinx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

tested on aarch64-linux.

```bash
❯ nix build github:r-ryantm/nixpkgs/94acfd69c17823b212a5200e9512427c33a3e2a8#regal

❯ ./result/bin/regal version  
Version:       0.41.1
Go Version:    go1.26.3
OPA Version:   1.17.0
Platform:      linux/arm64
Commit:        0.41.1
Timestamp:     unknown
Installed via: unknown
```

Reviewed-by: rinx <rinx@users.noreply.github.com>
