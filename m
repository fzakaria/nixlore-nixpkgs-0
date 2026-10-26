From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: add configure target for aarch64
Date: Mon, 26 Oct 2026 09:43:33 +0000
Message-ID: <574615.c6412935289@nixpkgs.nixlore.dev>
In-Reply-To: <574615@nixpkgs.nixlore.dev>
References: <574615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574615#issuecomment-6412935289
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cross compilation was successful in my tests. But the testing showed me, that OpenSSL 4.1 does not compile for musl at the moment. I'll fix this in another PR.
