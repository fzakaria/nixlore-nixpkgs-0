From: "rinx" <rinx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regal: Update regal package source to OPA org
Date: Thu, 08 Jan 2026 01:41:49 +0000
Message-ID: <477700.r3637385122@nixpkgs.nixlore.dev>
In-Reply-To: <477700@nixpkgs.nixlore.dev>
References: <477700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477700#pullrequestreview-3637385122
X-GitHub-Login: rinx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

@charlieegan3 Thanks!
Looks good to me :+1:

I tested on my aarch64darwin.

```bash
❯ nix build 'github:charlieegan3/nixpkgs/bf1c58f0801da335eb63c1d6b7ba018340283d43#regal'

❯ result/bin/regal version                        
Version:    0.37.0
Go Version: go1.25.5
Platform:   darwin/arm64
Commit:     0.37.0
Timestamp:  unknown
Hostname:   unknown
```

Reviewed-by: rinx <rinx@users.noreply.github.com>
