From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandoc-cli: test lua and server features are enabled by default
Date: Sun, 12 Jul 2026 11:51:35 +0000
Message-ID: <540913.r4679979708@nixpkgs.nixlore.dev>
In-Reply-To: <540913@nixpkgs.nixlore.dev>
References: <540913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540913#pullrequestreview-4679979708
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Root cause: fix the SDK-26.5 static-link regression for the Lua C bindings.

I'm not convinced just adding flags to the `pandoc-cli` package will ensure the features are enabled, especially if there's an underlying linking issue.

Have you tried (locally) rebasing this PR on master or nixpkgs-unstable,[^1] and then building/running the pandoc executables?

[^1]: so that you don't need to rebuild things like `stdenv`
