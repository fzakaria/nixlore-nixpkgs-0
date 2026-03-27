From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor-fhs: fix Codex CLI library dependencies
Date: Fri, 27 Mar 2026 15:11:52 +0000
Message-ID: <500369.c4143318834@nixpkgs.nixlore.dev>
In-Reply-To: <500369@nixpkgs.nixlore.dev>
References: <500369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500369#issuecomment-4143318834
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Codex CLI is included by default in Zed (does not need to be installed through the ACP registry).

I think people will expect that at least all the official features to be working by default. 

Moreover it's no so trivial to get the dynamic linker errors, it's not shown by the interface. And you get one error, find the correct pkg to install, then you get a second error, find the other pkg to install... Not a great experience.

Maybe we should expect NixOS users to be fluent with solving that kind of issues but libcap is not a big library at all.
