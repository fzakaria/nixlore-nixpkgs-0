From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.*-oss: update script: make maven dependency list stable
Date: Tue, 20 Jan 2026 22:09:24 +0000
Message-ID: <480804.r3684492385@nixpkgs.nixlore.dev>
In-Reply-To: <480804@nixpkgs.nixlore.dev>
References: <480804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480804#pullrequestreview-3684492385
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This impl will respect ordering when inserting new entries into `hashes`, ~~however it will not enforce ordering for already-present entries. I assume that is the intended behaviour?~~[^1]

The alternative approach (add entries and then sort the whole list after) would enforce all entries are sorted, including pre-existing ones.

---

This is zero-rebuilds:

> Package: added 0, removed 0, changed 0

[^1]: See [correction](https://github.com/NixOS/nixpkgs/pull/480804#discussion_r2710251190)
