From: "fifty-six" <fifty-six@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: enable startSession for run0
Date: Wed, 16 Sep 2026 02:22:37 +0000
Message-ID: <553446.c5691058527@nixpkgs.nixlore.dev>
In-Reply-To: <553446@nixpkgs.nixlore.dev>
References: <553446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553446#issuecomment-5691058527
X-GitHub-Login: fifty-six
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~stc should work with this specifically, because of the commit I linked. That was actually what I had tested with to start because I used to have the same bug. I believe the current stc on unstable might not have the fix though?~~

~~I've been running this change + the stc commit applied as a patch locally for testing for a while and I haven't seen the issue so I'd lean towards checking that first~~

Oh I see I misread your reply - I specifically don't have that and that's what I had tested with - but I do have a patch to stc which actually checks the session type that I'm not opposed to upstreaming if you'd be able to test since I can't repro
