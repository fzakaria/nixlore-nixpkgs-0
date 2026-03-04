From: "mvdan" <mvdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cue: ldflags version injection is now a no-op
Date: Wed, 04 Mar 2026 09:50:30 +0000
Message-ID: <496528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496528
X-GitHub-Login: mvdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have been stamping versions into `cue` binaries from VCS since v0.15.0; see https://github.com/Homebrew/homebrew-core/pull/270529 for example.

It seems like you already build from a git tag, so `cue version` should already work correctly. You can remove the `-ldflags` version injection, as it no longer does anything.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/496528
