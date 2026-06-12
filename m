From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.kafka-python: re-init at 2.3.2
Date: Fri, 12 Jun 2026 16:56:28 +0000
Message-ID: <441688.c4693384837@nixpkgs.nixlore.dev>
In-Reply-To: <441688@nixpkgs.nixlore.dev>
References: <441688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441688#issuecomment-4693384837
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is the above tag removal expected?

That is a CI-managed label, so CI will remove it if it's not expected.

Eval shows `added: 2`, however `bot.js` also checks commit messages:
https://github.com/NixOS/nixpkgs/blob/c04f9a23cfff329ecb007ea557815270688a8606/ci/github-script/bot.js#L399-L407

`re-init` isn't matched by the `/^\S+: init at\b/` pattern.

In this case, maybe you could reword the commit to say "init at" and clarify in the commit message body that another package used the same attribute in the past, and its alias was removed?
