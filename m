From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/make-btrfs-fs: replace fakeroot with unshare
Date: Sat, 16 Aug 2025 04:12:57 +0000
Message-ID: <434122.r3125631953@nixpkgs.nixlore.dev>
In-Reply-To: <434122@nixpkgs.nixlore.dev>
References: <434122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434122#pullrequestreview-3125631953
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be nice to know why the repart image builder doesn't seem to have this problem. Presumably it's somehow due to its combined use of `unshare --map-root-user` and `fakeroot`, but how does that work?
