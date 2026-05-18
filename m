From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blesh: 0.4.0-devel3 -> 0.4.0-devel3-unstable-2026-03-10
Date: Mon, 18 May 2026 14:48:29 +0000
Message-ID: <521218.c4478841856@nixpkgs.nixlore.dev>
In-Reply-To: <521218@nixpkgs.nixlore.dev>
References: <521218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521218#issuecomment-4478841856
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So first of all, thanks a lot for this! And welcome to the nixpkgs community!

I would like to note a few things here. None of that is something that you, @hibiday, did wrong and I really like the effort here to update that package (since I am a user of blesh myself).

So first, we recently had a discussion about new people coming in adding themselves as maintainers for packages. I didn't follow that discussion too closely, but as far as I remember (and everyone is welcome to correct me here) we kind of decided that we should be more conservative about adding maintainers right away.
That's why I am reluctant (but not in a negative sense, just... insecurity on my part really) with merging this.

Next, I would love to see whether we can actually have that patch you mentioned for the bash 5.3 fix applied to the current blesh package instead of having the package updated to an unstable version.
And with that, we could have a "blesh_unstable" package that uses a "unstable" version of blesh.

If you, @hibiday, want to explore and contribute what I mentioned here, I'd love to review patches!

(I am traveling until early next week and might respond slowly, though)
