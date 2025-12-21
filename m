From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] jetbrains: idea-oss, pycharm-oss: 2025.1.1.1 -> 2025.3.1
Date: Sun, 21 Dec 2025 23:29:40 +0000
Message-ID: <470774.c3679692075@nixpkgs.nixlore.dev>
In-Reply-To: <470774@nixpkgs.nixlore.dev>
References: <470774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470774#issuecomment-3679692075
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it'd be reasonable to split the non-oss packages into a separate update PR that can be merged early, seeing as they're passing while the oss packages need more attention.

IIUC, the old `-src` packages hadn't been updated in a while anyway?

EDIT: actually, this PR isn't bumping the non-oss packages. Ignore me. This does make me question which part of the PR is causing their rebuilds, though.
