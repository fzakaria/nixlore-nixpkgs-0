From: "lgbishop" <lgbishop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pychess: add standard-telnetlib
Date: Sat, 13 Sep 2025 04:20:05 +0000
Message-ID: <442459.c3287532129@nixpkgs.nixlore.dev>
In-Reply-To: <442459@nixpkgs.nixlore.dev>
References: <442459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442459#issuecomment-3287532129
X-GitHub-Login: lgbishop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm opting for this solution—simply add the missing dependency—as opposed to pinning the Python version as in [#442126](https://github.com/NixOS/nixpkgs/pull/442126). `telnetlib` is still in Python313+, just not in `stdlib`, so we simply have to explicitly specify it in the dependencies. So no real reason to pin Python itself (IMHO). If anyone has any objections please let me know.
Both solutions work perfectly however (at least on my x86_64 machines) :slightly_smiling_face:
Hopefully upstream releases a new version soon and we can upgrade to that and reassess dependencies. Can also think then about pinning Python to 3.13+ if necessary.
Thanks to everyone!
