From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arkenfox-userjs: 140.0 -> 140.1
Date: Mon, 03 Nov 2025 04:37:17 +0000
Message-ID: <457961.c3478877541@nixpkgs.nixlore.dev>
In-Reply-To: <457961@nixpkgs.nixlore.dev>
References: <457961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457961#issuecomment-3478877541
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would set
```nix
meta.changelog = "https://github.com/arkenfox/user.js/releases/tag/${version}";
```
