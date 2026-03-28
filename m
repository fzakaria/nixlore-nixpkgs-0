From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.wiktextract: init at 1.99.7-unstable-2026-03-26
Date: Sat, 28 Mar 2026 00:19:26 +0000
Message-ID: <441239.r4024269827@nixpkgs.nixlore.dev>
In-Reply-To: <441239@nixpkgs.nixlore.dev>
References: <441239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441239#pullrequestreview-4024269827
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add
```nix
passthru.updateScript = unstableGitUpdater { };
```
for the packages with an unstable version.
