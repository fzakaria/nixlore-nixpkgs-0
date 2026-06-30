From: "jthulhu" <jthulhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lean4 is not automatically updated by the nixpkgs bot
Date: Tue, 30 Jun 2026 10:26:18 +0000
Message-ID: <536990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536990
X-GitHub-Login: jthulhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The lean4 package has a relatively simple update procedure (when it works), which is just changing the version and hash of the source.  For other packages, the bot is capable of automatically making these updates, which in turn means that maintainers of lean4 can commit the update.  This is especially important as the lean4 maintainer team has no commiter in it.

However, for lean4, there doesn't seem to be automatically written updates, even though there seems to be some code for it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/536990
