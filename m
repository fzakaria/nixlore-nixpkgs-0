From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: use tags instead of rev, remove unnecessary string interpolation
Date: Wed, 24 Dec 2025 22:47:17 +0000
Message-ID: <473846.c3690581460@nixpkgs.nixlore.dev>
In-Reply-To: <473846@nixpkgs.nixlore.dev>
References: <473846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473846#issuecomment-3690581460
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building `openllm` on current master returns:

```
error: fetchFromGitHub requires one of either `rev` or `tag` to be provided (not both).
```

So this PR actually fixes this bug, but only to encounter another bug down the line. I believe the resolution of that bug (failed units tests) is therefore not in the scope of this PR.

Edit: in fact, a similar problem (although not exactly the same issue) on this package was [already reported](https://github.com/NixOS/nixpkgs/issues/376692), on which I have commented with the latest error log.
