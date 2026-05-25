From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchgit: non-deterministic builds
Date: Mon, 25 May 2026 22:51:31 +0000
Message-ID: <524215.c4537781852@nixpkgs.nixlore.dev>
In-Reply-To: <524215@nixpkgs.nixlore.dev>
References: <524215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/524215#issuecomment-4537781852
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem seems to be that the new output contains files like `.git/modules/src/libshared/objects/pack/tmp_rev_Gp8OD8`. The file names are random, so the output isn't even consistent from one build to the next.
