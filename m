From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/tests: implement X11 for nspawn; nixos/tests/firefox*: migrate to nspawn
Date: Thu, 22 Oct 2026 13:27:29 +0000
Message-ID: <543078.c6341931240@nixpkgs.nixlore.dev>
In-Reply-To: <543078@nixpkgs.nixlore.dev>
References: <543078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543078#issuecomment-6341931240
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!

> I also wanted to address this feedback.

Thanks for getting back to this, that's appreciated.
To be clear, I'm not generally against long commit messages, but IMHO there's complexity where more context is warranted and sometimes less so.

The example I cited above about moving methods around is something I consider overly detailed for a relatively trivial change. OTOH three times the size (I'm making up numbers, please don't misread this as me imposing fixed lengths, but I hope the overall point is clear) is fine for tracing back a e.g. a nasty race condition. At the end of the day I think that "long commit message" or "long comment" is a good signal for "there's some hidden context worth knowing that isn't easily understandable from the code".

ANd to be clear, I'm certainly not perfect either and I don't want to reject PRs based on that (as indicated earlier), but I see this popping up more and more which is why I decided to give this feedback to people.

> I requested this wording, length, composition and refined it when it wasn't up to my expectations. If there's something wrong with my writing, it's on me, the author of the writing, not the tool I used.

Thanks for pointing this out and apologies for the wrong assumption then. Will keep that in mind for the future.
