From: "jontxux" <jontxux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntfs3g: 2026.9.18 -> 2026.9.28
Date: Wed, 07 Oct 2026 11:49:37 +0000
Message-ID: <568478.r5441818686@nixpkgs.nixlore.dev>
In-Reply-To: <568478@nixpkgs.nixlore.dev>
References: <568478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568478#pullrequestreview-5441818686
X-GitHub-Login: jontxux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested on x86_64-linux (NixOS unstable), applied on top of current master.

- Builds fine and `ntfs-3g --version` reports 2026.9.28.
- On a 64 MB image file, side by side with 2026.9.18: `mkntfs`, `ntfscp`, `ntfsls`, `ntfscat` (bytes read back identical), `ntfsinfo`, `ntfsfix -n`, `ntfsresize -i`, `ntfsclone` and `ntfscmp` all behave the same.

Not tested: actually mounting a volume, and the reverse dependencies.

Disclosure: the tests were scripted and run with Claude Code (claude-opus-5-5), which also drafted this comment; I reviewed the results.

Reviewed-by: jontxux <jontxux@users.noreply.github.com>
