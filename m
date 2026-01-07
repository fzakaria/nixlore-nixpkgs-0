From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: hydra
Date: Wed, 07 Jan 2026 19:22:39 +0000
Message-ID: <476278.c3720406210@nixpkgs.nixlore.dev>
In-Reply-To: <476278@nixpkgs.nixlore.dev>
References: <476278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476278#issuecomment-3720406210
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, after fixing the issues with libpqxx, there's another issue with hydra failing perlcritic checks. I made a PR upstream to resolve those issues, but it doesn't apply cleanly since we're a bit behind on their master.

I'll look into fixing that later, something with fetchpatch2 and exclude should work for that.
