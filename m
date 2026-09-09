From: "aaravrav" <aaravrav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc4: init at 3.0.24-unstable-2026-10-07
Date: Wed, 09 Sep 2026 19:09:12 +0000
Message-ID: <558714.c5607277714@nixpkgs.nixlore.dev>
In-Reply-To: <558714@nixpkgs.nixlore.dev>
References: <558714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558714#issuecomment-5607277714
X-GitHub-Login: aaravrav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> we should still be doing basic testing and keeping an eye on updates

Yes, what I'm thinking is we can download and test the already compiled artifact from the [r-ryantm binary cache](https://nixpkgs-update-cache.nix-community.org/) and run a runtime test ourselves, perhaps for every r-ryantm PR, or maybe once a week or so? What testing cadence do you think makes the most sense? 

And to that end, I’ve added an install check that generates short audio and video fixtures with ffmpeg, plays them through cvlc using dummy audio/video outputs, and verifies the decoded output sizes for both streams.

I've also added you as a co-maintainer. Thanks
