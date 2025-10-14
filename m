From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "devShellTools.unstructuredDerivationInputEnv: Match passAsFile basename"
Date: Tue, 14 Oct 2025 16:00:13 +0000
Message-ID: <451929.r3336414877@nixpkgs.nixlore.dev>
In-Reply-To: <451929@nixpkgs.nixlore.dev>
References: <451929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451929#pullrequestreview-3336414877
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> make it conditional on `config.enableConvertHash or false` and then fail nicely on evaluators that don't support it.

This sounds reasonable on first glance.

I guess we can discuss more in depth on a reapply PR, for now I approve of reverting.

Reviewed-by: MattSturgeon <MattSturgeon@users.noreply.github.com>
