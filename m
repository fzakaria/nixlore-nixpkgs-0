From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: signal-desktop-bin: deprecate?
Date: Sun, 24 Aug 2025 12:30:14 +0000
Message-ID: <436458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436458
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With `signal-desktop` being in nixpkgs for a while now, I think it may be time to deprecate `signal-desktop-bin`. I’ve been considering this for some time, and https://github.com/NixOS/nixpkgs/pull/435132#pullrequestreview-3134405024 shows that I’m not the only one thinking about it.

The current packaging situation for `signal-desktop-bin` is as follows:
- `x86_64-linux`: uses the official .deb package
- `aarch64-linux`: uses an unofficial COPR repo
- `darwin`: uses the official .dmg package

Meanwhile, `signal-desktop` has source builds for both `x86_64-linux` and `aarch64-linux`. But it does not have builds for `darwin`.

I'm in favor of deprecating the binary packages, but what should we do with the darwin build?

I’ve been keeping the binary packages updated on all three platforms, but I’m not planning to keep maintaining the darwin build if we drop the linux binaries. So, unless someones steps up to maintain the darwin build, I think the best option would be to remove it even without a replacement.

CC: @Mic92 @equirosa @urandom2 @bkchr @emilazy

---
GitHub: https://github.com/NixOS/nixpkgs/issues/436458
