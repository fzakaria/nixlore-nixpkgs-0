From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dump1090-fa: fix build
Date: Mon, 05 Oct 2026 11:16:47 +0000
Message-ID: <570092.r5413658136@nixpkgs.nixlore.dev>
In-Reply-To: <570092@nixpkgs.nixlore.dev>
References: <570092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570092#pullrequestreview-5413658136
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
env.NIX_CFLAGS_COMPILE = "-Wno-error=format-truncation";
```
Would this work also? Arguably less fragile than a patch.
Also please reference the upstream PR/issue in a comment.
Thank you for this by the way!
