From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: minor updates
Date: Tue, 10 Nov 2026 11:00:39 +0000
Message-ID: <586000.c6765608241@nixpkgs.nixlore.dev>
In-Reply-To: <586000@nixpkgs.nixlore.dev>
References: <586000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586000#issuecomment-6765608241
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Once merged, are you doing the removal of pg14 or should I do this?

Feel free to do it, I won't get to it soon. Although we should wait for the latest PG14 to reach any channel before merging the drop to have it cached.

More importantly, `libpq` needs to be bumped, too. Can you send that to staging?
