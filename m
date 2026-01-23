From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] zotero: 7.0.30 -> 8.0.2, build from source
Date: Fri, 23 Jan 2026 17:14:56 +0000
Message-ID: <483099.c3791344008@nixpkgs.nixlore.dev>
In-Reply-To: <483099@nixpkgs.nixlore.dev>
References: <483099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483099#issuecomment-3791344008
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 483099`
Commit: [`8ee9fdf1bba6cbe911ce442df5824cfcf0adfbdf`](https://github.com/NixOS/nixpkgs/commit/8ee9fdf1bba6cbe911ce442df5824cfcf0adfbdf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8ee9fdf1bba6cbe911ce442df5824cfcf0adfbdf..pull/483099/head))
Merge: [`33624dec681d9ba547b10f1640d703a431808c37`](https://github.com/NixOS/nixpkgs/commit/33624dec681d9ba547b10f1640d703a431808c37)

Logs: https://github.com/Mynacol/nixpkgs-review-gha/actions/runs/21293779494

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- zotero

---
### `aarch64-linux`

  :x: 1 package failed to build:

- zotero

---

Error logs: `aarch64-linux`

zotero
<pre>Using source directory of /build/source/build

======================================================

Original version:

8.0.SOURCE

Modified version:

8.0

======================================================

hash-linux-arm64 not found -- downloading

/build/source/app/scripts/fetch_xulrunner: line 650: pushd: firefox-linux-arm64: No such file or directory</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- zotero

---

Error logs: `x86_64-darwin`

zotero
<pre>b&#x27;chrome/content/zotero/xpcom/translate/modules/utilities/resource/dateFormats.json&#x27;
---
b&#x27;translators/CLAUDE.md&#x27;
	is a duplicate of
b&#x27;translators/AGENTS.md&#x27;
---
WARNING: Found 842 duplicate files taking 2486114 bytes
Stripped 0 bytes
Deoptimized 0/7344 in ./omni.ja
Building Zotero.app
ChannelPrefs.framework/
ChannelPrefs.framework/_CodeSignature/
ChannelPrefs.framework/Resources/
ChannelPrefs.framework/ChannelPrefs
ChannelPrefs.framework/Resources/Info.plist
ChannelPrefs.framework/_CodeSignature/CodeResources
source not found twice in ChannelPrefs

source
stringWithCString:encoding:</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- zotero
