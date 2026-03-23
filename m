From: "rinx" <rinx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regal: 0.38.1 -> 0.39.0
Date: Mon, 23 Mar 2026 21:40:08 +0000
Message-ID: <502676.r3994869554@nixpkgs.nixlore.dev>
In-Reply-To: <502676@nixpkgs.nixlore.dev>
References: <502676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502676#pullrequestreview-3994869554
X-GitHub-Login: rinx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me.

tested on aarch64-linux.

```bash
❯ nix build github:r-ryantm/nixpkgs/3e9c65b4f7dea91f6b8a257726e18d608dca06a7#regal

❯ ./result/bin/regal version
Version:       0.39.0
Go Version:    go1.26.1
OPA Version:   1.14.0
Platform:      linux/arm64
Commit:        0.39.0
Timestamp:     unknown
Installed via: unknown
```

Reviewed-by: rinx <rinx@users.noreply.github.com>
