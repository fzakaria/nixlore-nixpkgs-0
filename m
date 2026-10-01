From: "rinx" <rinx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regal: 0.42.0 -> 0.43.0
Date: Thu, 01 Oct 2026 02:01:11 +0000
Message-ID: <568322.r5374090344@nixpkgs.nixlore.dev>
In-Reply-To: <568322@nixpkgs.nixlore.dev>
References: <568322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568322#pullrequestreview-5374090344
X-GitHub-Login: rinx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

tested on aarch64-linux

```bash
❯ nix build github:r-ryantm/nixpkgs/3ea31d6f742f1b478c33610f4f0d764d8069ac86#regal

❯ ./result/bin/regal version                                                                                        
Version:       0.43.0
Go Version:    go1.26.8
OPA Version:   1.21.0
Platform:      linux/arm64
Commit:        0.43.0
Timestamp:     unknown
Installed via: unknown
```

Reviewed-by: rinx <rinx@users.noreply.github.com>
