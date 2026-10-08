From: "kacper-uminski" <kacper-uminski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codechecker: 6.28.0 -> 6.29.1
Date: Thu, 08 Oct 2026 22:34:24 +0000
Message-ID: <542462.c6070406714@nixpkgs.nixlore.dev>
In-Reply-To: <542462@nixpkgs.nixlore.dev>
References: <542462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542462#issuecomment-6070406714
X-GitHub-Login: kacper-uminski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@felixsinger I tried updating to 28.3 (the newest non-breaking update.) It does not seem to update cleanly against release-26.05. I have a minimal attempt [here](https://github.com/kacper-uminski/nixpkgs/tree/codechecker). It wants lxml-stubs, which I assume master gets via some transitive dependency. types-setuptools is also needed, but is already packaged so I could just add it to the deps.

29.1 wants even more stuff. :(
