From: "nirvdrum" <nirvdrum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastmail-desktop: 1.4.0 -> 1.6.0
Date: Mon, 31 Aug 2026 15:21:34 +0000
Message-ID: <550556.c5480470355@nixpkgs.nixlore.dev>
In-Reply-To: <550556@nixpkgs.nixlore.dev>
References: <550556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550556#issuecomment-5480470355
X-GitHub-Login: nirvdrum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@supermarin Fair enough. I tend to be thorough in both code comments and commit messages, particularly when subtle system effects can lull you into a false sense of security. I guess that's less common than I realized, given you're not the first person to assume a detailed message was bot-generated. But, I don't like attaching my name to text I didn't write. And I don't like how LLM-generated messages do hard-wrapping of commit messages.

I placed a detailed comment in the _.nix_ file because it's really easy to look at what's there and assume you can simplify it, to the point where I don't believe the git log would be consulted. Normally, I'd rely a regression test to catch such a change, but I don't know how write one in the _nixpkgs_ repo. I do know that six months from now I'm unlikely to recall all the finer details of that debug session, so I wrote the context I wish I had.

The commit message elaborates on the broader context. At least, that's the divide I was going for. This is my first _nixpkgs_ contribution, so apologies if it violates norms. I looked at other packages for inspiration; most don't have detailed comments, but most are also rather straightforward. Absent guidance I went with what I know, but I'm happy to move things around.
