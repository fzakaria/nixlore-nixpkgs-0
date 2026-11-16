From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rssguard: 5.2.5 -> 5.3.0
Date: Mon, 16 Nov 2026 21:46:51 +0000
Message-ID: <587385.c6930363953@nixpkgs.nixlore.dev>
In-Reply-To: <587385@nixpkgs.nixlore.dev>
References: <587385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587385#issuecomment-6930363953
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@keenanweaver I added a change to only build the tests if we'll use them. Upstream has a smoke test for darwin but it looks like a pain to configure so this seemed good enough.
