From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] zotero: 7.0.30 -> 8.0.2, build from source
Date: Fri, 23 Jan 2026 18:15:45 +0000
Message-ID: <483099.c3791622049@nixpkgs.nixlore.dev>
In-Reply-To: <483099@nixpkgs.nixlore.dev>
References: <483099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483099#issuecomment-3791622049
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 483099`
Commit: [`8f3a5d57d0d666a62d2daa3f14459b7bf25fa9b8`](https://github.com/NixOS/nixpkgs/commit/8f3a5d57d0d666a62d2daa3f14459b7bf25fa9b8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8f3a5d57d0d666a62d2daa3f14459b7bf25fa9b8..pull/483099/head))
Merge: [`c966c209617dc2a904c48bc0c60a285628934bca`](https://github.com/NixOS/nixpkgs/commit/c966c209617dc2a904c48bc0c60a285628934bca)

Logs: https://github.com/Mynacol/nixpkgs-review-gha/actions/runs/21295326662

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- zotero

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- zotero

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
