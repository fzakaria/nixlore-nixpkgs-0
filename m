From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: rename NAHO developer identity to Noah Biewesch and add email
Date: Sat, 16 May 2026 00:36:00 +0000
Message-ID: <519557.c4464759308@nixpkgs.nixlore.dev>
In-Reply-To: <519557@nixpkgs.nixlore.dev>
References: <519557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519557#issuecomment-4464759308
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> deprecation phases when making breaking changes inside lib.maintainers

IIUC, `lib.maintainers` is only _intended_ to be used internally. Therefore, external users should _expect_ breaking changes on any given revision bump.
