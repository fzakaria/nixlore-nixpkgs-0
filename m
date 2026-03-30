From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmms: 1.2.2 -> 1.2.2-unstable-2026-04-21
Date: Mon, 30 Mar 2026 02:43:21 +0000
Message-ID: <501041.r4027732459@nixpkgs.nixlore.dev>
In-Reply-To: <501041@nixpkgs.nixlore.dev>
References: <501041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501041#pullrequestreview-4027732459
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add
```nix
passthru.updateScript = unstableGitUpdater { };
```
