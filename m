From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zotero: Use release channel
Date: Mon, 18 May 2026 09:02:16 +0000
Message-ID: <519431.c4476057944@nixpkgs.nixlore.dev>
In-Reply-To: <519431@nixpkgs.nixlore.dev>
References: <519431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519431#issuecomment-4476057944
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 519431`
Commit: [`e12e83406075733de4214b70693223ed7bfd0cce`](https://github.com/NixOS/nixpkgs/commit/e12e83406075733de4214b70693223ed7bfd0cce) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e12e83406075733de4214b70693223ed7bfd0cce..pull/519431/head))
Merge: [`d3ae9242c2638e16b945d3ec85c787b6ae9e3f30`](https://github.com/NixOS/nixpkgs/commit/d3ae9242c2638e16b945d3ec85c787b6ae9e3f30)

Logs: https://github.com/Mynacol/nixpkgs-review-gha/actions/runs/26023232578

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
WARNING: Found 897 duplicate files taking 2787856 bytes
Stripped 0 bytes
Deoptimized 0/7467 in ./omni.ja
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
