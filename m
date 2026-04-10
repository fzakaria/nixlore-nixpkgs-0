From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: uutils-coreutils: 0.8.0 package size 100x larger
Date: Fri, 10 Apr 2026 08:47:00 +0000
Message-ID: <507675.c4222318612@nixpkgs.nixlore.dev>
In-Reply-To: <507675@nixpkgs.nixlore.dev>
References: <507675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507675#issuecomment-4222318612
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that this draws more attention: https://github.com/NixOS/nixpkgs/pull/507379#issuecomment-4221615764

I would gladly accept a patch to revert back to the "old" `ln -s` style for the build. I have actually tried myself writing that patch, but I failed because I didn't see a way to specify the appropriate flag for `make` (whitespace was the issue).
If someone comes up with a proper patch, I am more than happy to merge it!
