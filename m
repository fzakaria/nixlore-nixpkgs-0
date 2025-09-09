From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CI: Do not remove "needs reviewer" tag when only GitHub Actions reviewed
Date: Tue, 09 Sep 2025 02:10:59 +0000
Message-ID: <441361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441361
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GitHub Actions sometimes post reviews. Such as:

https://github.com/NixOS/nixpkgs/blob/9e69fc52e7cf7b9e1faa12631f5104d1969c40a7/ci/github-script/prepare.js#L40-L52

And this will cause the "needs reviewer" tag to be removed:

https://github.com/NixOS/nixpkgs/blob/9e69fc52e7cf7b9e1faa12631f5104d1969c40a7/ci/github-script/labels.js#L95-L110

I think this may not be expected. Example when this happens: https://github.com/NixOS/nixpkgs/pull/371078#event-19575545105

---
GitHub: https://github.com/NixOS/nixpkgs/issues/441361
