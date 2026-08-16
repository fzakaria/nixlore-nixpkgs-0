From: "ginkogruen" <ginkogruen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cook-cli: re-add server
Date: Sun, 16 Aug 2026 21:31:17 +0000
Message-ID: <552347.r4947351163@nixpkgs.nixlore.dev>
In-Reply-To: <552347@nixpkgs.nixlore.dev>
References: <552347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552347#pullrequestreview-4947351163
X-GitHub-Login: ginkogruen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hey, I appreciate you thinking about how the derivation could be improved.

In this case however I feel like adjusting the description to reflect the specific set of Cargo features is overengineered and goes against the [guidelines which specify the `meta.description` to be "Be short, just one sentence."](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes). While still a sentence, with the features appended it is no longer short.

In the same vein I think the `let in` binding adds an unneeded complexity to the derivation making it a bit harder to read.

Therefore I'd prefer for you to revert your newest commit and return to the last review and approved state. In the future I'd much rather discuss changes to a reviewed pull request first before adding new commits.

Especially because `cook-cli` currently lacks the `server` command, which I believe to be essential, I think it would be good to get the "fix" merged as fast as possible.

If @emilioziniades feels differently about this change or if I have overlooked some benefits / necessity of this I'm of course open to have my mind changed but currently I don't think this is the way to go.
