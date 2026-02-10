From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarnConfigHook: rewrite git URLs in package.json
Date: Tue, 10 Feb 2026 19:53:32 +0000
Message-ID: <489040.r3781208139@nixpkgs.nixlore.dev>
In-Reply-To: <489040@nixpkgs.nixlore.dev>
References: <489040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489040#pullrequestreview-3781208139
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In general, it feels this PR is diverging a little bit. I'm sorry but it often feels like that with Claude... I'm considering maybe we should revert #488109 to fix the breakage it caused, and try to test thoroughly these edge cases here. It'd also be nice to collect a list of packages we encountered and that are worth testing.
