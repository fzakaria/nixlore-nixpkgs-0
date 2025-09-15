From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] seafile-client: 9.0.14 -> 9.0.15
Date: Mon, 15 Sep 2025 04:31:30 +0000
Message-ID: <443042.r3222872866@nixpkgs.nixlore.dev>
In-Reply-To: <443042@nixpkgs.nixlore.dev>
References: <443042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443042#pullrequestreview-3222872866
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be nice to add
```nix
meta.changelog = "https://github.com/haiwen/seafile-client/releases/tag/${src.tag}";
