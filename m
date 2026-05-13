From: "w-lfchen" <w-lfchen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obsidian: use the bundled Electron in Obsidian binary instead of from nixpkgs
Date: Wed, 13 May 2026 13:34:04 +0000
Message-ID: <519466.r4282045808@nixpkgs.nixlore.dev>
In-Reply-To: <519466@nixpkgs.nixlore.dev>
References: <519466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519466#pullrequestreview-4282045808
X-GitHub-Login: w-lfchen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> enforces Obsidian to use electron_39

you can override it


> Obsidian team seems to have patched Electron itself in the updates between v1.11.4 and v1.12.7

proof?

> This commit also attempts to improve Electron's secret store auto-detection.

this should be done in a separate commit, maybe even a separate pr.
and shouldn't this be directed at electron?

using obsidian's electron invalidates any nix-specific patches to electron. i am opposed to doing that.
