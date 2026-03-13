From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] vscode: add hicolor icon
Date: Fri, 13 Mar 2026 16:43:45 +0000
Message-ID: <474772.c4056482919@nixpkgs.nixlore.dev>
In-Reply-To: <474772@nixpkgs.nixlore.dev>
References: <474772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474772#issuecomment-4056482919
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remember the criteria for a backport:

---
The release branches should generally only receive backwards-compatible changes, both for the Nix expressions and derivations. Here are some examples of changes that are okay to backport:

✔️ New packages, modules and functions
✔️ Security fixes
✔️ Package version updates
✔️ Patch versions with fixes
✔️ Minor versions with new functionality, but no breaking changes

In addition, major package version updates with breaking changes are also acceptable for:

✔️ Services that would fail without up-to-date client software, such as spotify, steam, and discord
✔️ Security critical applications, such as firefox and chromium
---

This is a major version update (1.106 -> 1.111) with compatibility implications for plugins. It doesn't fix a known security issue. It's not applicable.
