From: "attoknot" <attoknot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] anki: 25.09.4 -> 26.08, fix build
Date: Sun, 02 Aug 2026 02:09:38 +0000
Message-ID: <545869.c5154595571@nixpkgs.nixlore.dev>
In-Reply-To: <545869@nixpkgs.nixlore.dev>
References: <545869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545869#issuecomment-5154595571
X-GitHub-Login: attoknot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah. Looks like it is trying to download dev-dependencies. I will try to fix it. 

Also, turns out anki on master is broken (irrelevant of my changes) for a similar (same?) reason.

One thing I noticed is that `uv export --no-dev` is outputting 0 packages (both on the old version and master)
