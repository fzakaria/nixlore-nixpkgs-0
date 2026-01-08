From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] topicctl: 1.23.1 -> 2.0.0
Date: Thu, 08 Jan 2026 06:30:05 +0000
Message-ID: <477947.c3722261452@nixpkgs.nixlore.dev>
In-Reply-To: <477947@nixpkgs.nixlore.dev>
References: <477947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477947#issuecomment-3722261452
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`topicctl repl --broker-addr=...` works

I think the major v bump is because of:

> Starting with this release, the placement strategy used for during rebalance will default to cross-rack (previously any); this ensures that replicas for each partition are all in different racks

We could probably backport this safely, but leaving for unstable only unless someone requests it in 25.11.
