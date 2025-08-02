From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davinci-resolve{,studio}: 20.0 -> 20.0.1
Date: Sat, 02 Aug 2025 02:49:03 +0000
Message-ID: <427309.c3146155717@nixpkgs.nixlore.dev>
In-Reply-To: <427309@nixpkgs.nixlore.dev>
References: <427309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427309#issuecomment-3146155717
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason, nixpkgs-review is building a ton of other packages completely unrelated to this change (I can pretty confidently say that this commit does not effect, for example, `spidermonkey`). I ran the GHA to see if I could replicate what @dtomvan was seeing, and I reviewed the logs while it was running.

I'll try rebasing to see if it helps. (If anyone else wants to try running nixpkgs-review on their own system, its helpful)

**EDIT:** I ran nixpkgs-review again locally with the same passing result as before on x86_64-linux.
