From: "axodentally" <axodentally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/46] [Backport release-25.11] Gnome updates 2026-02-14
Date: Mon, 30 Mar 2026 12:26:40 +0000
Message-ID: <495324.c4154658116@nixpkgs.nixlore.dev>
In-Reply-To: <495324@nixpkgs.nixlore.dev>
References: <495324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495324#issuecomment-4154658116
X-GitHub-Login: axodentally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@limwa, I did not know that the problem was connected to the newer wireplumber version, I think I just tried backporting all the changes from master, that made sense to me by reading the commit message. But I seem to have overlooked the other two commits of that PR.

Personally I would say backporting those is still better, even when not relevant, just to be consistent with the master branch. But I am open to other opinions!
