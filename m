From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytest-shared-session-scope: mark broken for pytest-xdist > 3.6.1
Date: Wed, 27 Aug 2025 18:20:38 +0000
Message-ID: <437587.r3161244291@nixpkgs.nixlore.dev>
In-Reply-To: <437587@nixpkgs.nixlore.dev>
References: <437587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437587#pullrequestreview-3161244291
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Overriding Python dependencies isn't allowed within `python3Packages`.
You can set
```nix
meta.broken = lib.versionAtLeast pytest-xdist.version "3.7.0";
```
