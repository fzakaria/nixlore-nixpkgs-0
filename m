From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lastpass-cli: fix build failure with cmake 4
Date: Fri, 17 Oct 2025 04:47:23 +0000
Message-ID: <452443.r3348281391@nixpkgs.nixlore.dev>
In-Reply-To: <452443@nixpkgs.nixlore.dev>
References: <452443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452443#pullrequestreview-3348281391
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No need to add the patch to the tree.

Use `fetchpatch` to get it directly from:

```
https://github.com/lastpass/lastpass-cli/commit/31a4ad5f735933ff8e96403103d5b4f61faee945.patch
```
