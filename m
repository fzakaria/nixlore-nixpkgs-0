From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fonts/gdouros: fix dead source
Date: Thu, 26 Nov 2026 12:15:42 +0000
Message-ID: <593521.r6073944378@nixpkgs.nixlore.dev>
In-Reply-To: <593521@nixpkgs.nixlore.dev>
References: <593521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593521#pullrequestreview-6073944378
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Per https://github.com/NixOS/nixpkgs/issues/593420#issuecomment-7191395174, I think the premise of this PR is incorrect. The Internet Archive URLs are working for me, and the 429 error reported in #593420 indicates the downloads were failing because archive.org was receiving too many requests, not because the links are genuinely dead.

That said, I think this is a good change for the sake of (a) providing a more reliable download, and (b) per the comment on the diff, being able to provide the files under a more permissive license.

I also think it's worth adding a comment to the `src` definition to explain why we're using the source we're using.
