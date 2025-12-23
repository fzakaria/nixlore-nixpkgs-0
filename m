From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treefmt/tests: Fix whitespace
Date: Tue, 23 Dec 2025 01:16:42 +0000
Message-ID: <473406.r3606221403@nixpkgs.nixlore.dev>
In-Reply-To: <473406@nixpkgs.nixlore.dev>
References: <473406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473406#pullrequestreview-3606221403
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested locally with:

```
$ nix-build -A nixfmt-tree.tests -A treefmt.tests
```

since `nixpkgs-review -a treefmt.tests` didn't build anything.

Reviewed-by: MattSturgeon <MattSturgeon@users.noreply.github.com>
