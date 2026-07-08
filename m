From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mattermost: update patches
Date: Wed, 08 Jul 2026 03:40:13 +0000
Message-ID: <538858.r4650717280@nixpkgs.nixlore.dev>
In-Reply-To: <538858@nixpkgs.nixlore.dev>
References: <538858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538858#pullrequestreview-4650717280
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-build -A mattermost.tests fails:

```
source root is source
Running phase: patchPhase
applying patch /nix/store/f228scr2kb7j20cxdmyfwdnr309f8d3d-mattermost-remove-free-banner.patch
can't find file to patch at input line 5
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
...
```
