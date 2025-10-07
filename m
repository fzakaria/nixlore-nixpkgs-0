From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] buildEnv: support fixed-point arguments
Date: Tue, 07 Oct 2025 13:23:01 +0000
Message-ID: <432957.r3309790858@nixpkgs.nixlore.dev>
In-Reply-To: <432957@nixpkgs.nixlore.dev>
References: <432957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432957#pullrequestreview-3309790858
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Requesting changes for:

1. The questions I have about `pname`, `version`, and `name`.
2. The situation with `derivationArgs` priority and overlap.

Beyond that, it would be so much easier to ✅ this PR with tests. There are many, many subtle scenarios and there are no tests in the tree that I can see. I find myself having a crisis of confidence in trying to work up the courage to merge this, even though I very much agree with its motivation. If there were a prior PR with tests, it would allow this PR to show that it changed the implementation but did _not_ change the produced artifacts.

I have a bunch of other feedback about documentation, which I don't think is blocking, but as long as we're writing things, can be sorted out.
