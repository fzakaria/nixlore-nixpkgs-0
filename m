From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bootstrap GHC from source
Date: Tue, 24 Mar 2026 20:36:04 +0000
Message-ID: <503150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503150
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the C full-source bootstrap has been mostly solved for x86 (https://github.com/NixOS/nixpkgs/pull/479322), I think it would be good to start working on bootstrapping other various toolchains. GHC is interesting, it doesn't seem like there's a terribly good history (https://www.joachim-breitner.de/blog/748-Thoughts_on_bootstrapping_GHC). One the one hand, that means that this is a pretty challenging bootstrap. On the other hand, that's additional motivation to get a clean history.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/503150
