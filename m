From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchtorrent: fix single-file torrents
Date: Sat, 07 Mar 2026 23:46:48 +0000
Message-ID: <497402.c4017675239@nixpkgs.nixlore.dev>
In-Reply-To: <497402@nixpkgs.nixlore.dev>
References: <497402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497402#issuecomment-4017675239
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And indeed that seems to work! I've just pushed a proof-of-concept commit that has a torrent with a single webseeded file, and which fails without your changes, at https://github.com/me-and/nixpkgs/tree/steb/fetchtorrent. The code can definitely be made clearer, but this proves the theory, and also proves your changes work.

Feel free to take the latest commit there and include it in this PR, with whatever tidying / refactoring / &c. you deem appropriate, or if you don't want to, I'll create a follow-up PR once this one has been merged.
