From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] snis-assets: switch to unofficial snapshots; update meta
Date: Sat, 26 Jul 2025 16:00:48 +0000
Message-ID: <428618.c3122092419@nixpkgs.nixlore.dev>
In-Reply-To: <428618@nixpkgs.nixlore.dev>
References: <428618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428618#issuecomment-3122092419
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For your repo: please don't make tags when sources are not changed.

It exits early if that's the case: https://github.com/marcin-serwin/snis-assets-snapshotter/blob/e1338f793749039899bf4acc50096d830757d273/snapshot.sh#L11
