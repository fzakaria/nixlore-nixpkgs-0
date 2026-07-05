From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Passage: Add plugin passthru
Date: Sun, 05 Jul 2026 13:01:00 +0000
Message-ID: <524417.c4886128759@nixpkgs.nixlore.dev>
In-Reply-To: <524417@nixpkgs.nixlore.dev>
References: <524417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524417#issuecomment-4886128759
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd argue that if user cares about which particular implementation of an encryption tool he is using, he probably knows what he is doing.

In my opinion (and I've done a lot of weird things with overrides), if you can achieve what you want by reading the source and writing `.override/.overrideDerivation`, that is good UX. If stuff you want is hidden in let-binding and the only way is to copy-paste whole expression from nixpkgs, that is bad UX.
