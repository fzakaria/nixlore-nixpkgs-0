From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: curl: c-ares support breaks darwin sandbox
Date: Sat, 04 Apr 2026 21:32:34 +0000
Message-ID: <462625.c4187781227@nixpkgs.nixlore.dev>
In-Reply-To: <462625@nixpkgs.nixlore.dev>
References: <462625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462625#issuecomment-4187781227
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess we should spend some time looking into this again.

I am happy to see that the darwin sandbox fix above was merged. I wonder if it's okay to expect users to use Nix 2.31 or newer as older versions will not have this fix.

As we have already entered the 26.05 release cycle, I'd suggest starting work on this for 26.11.
