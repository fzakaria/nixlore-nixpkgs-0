From: "soywod" <soywod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] comodoro: 0.1.2 -> 2.0.0
Date: Sun, 16 Aug 2026 14:40:45 +0000
Message-ID: <552802.c5307976143@nixpkgs.nixlore.dev>
In-Reply-To: <552802@nixpkgs.nixlore.dev>
References: <552802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552802#issuecomment-5307976143
X-GitHub-Login: soywod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generated files are shipped with release archive made on GitHub Actions, so it's normal. They are first generated for the archive, then installed in case you run it on your machine.

NIX_LDFLAGS is necessary at runtime; derivation is the same, but without this your binary cannot link properly on dbus and fail at runtime.
