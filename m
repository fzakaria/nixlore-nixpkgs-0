From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupatch: disable flaky test
Date: Sat, 30 May 2026 03:19:35 +0000
Message-ID: <525807.r4394219195@nixpkgs.nixlore.dev>
In-Reply-To: <525807@nixpkgs.nixlore.dev>
References: <525807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525807#pullrequestreview-4394219195
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

built 50 times locally w/o error 👍

```
$ (set -e; for i in $(seq 1 50); do nix-build -A gnupatch --check ; done)
```

Reviewed-by: uninsane <uninsane@users.noreply.github.com>
