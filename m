From: "ern775" <ern775@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wire-desktop: build from source
Date: Sun, 15 Mar 2026 13:09:25 +0000
Message-ID: <499529.c4062957602@nixpkgs.nixlore.dev>
In-Reply-To: <499529@nixpkgs.nixlore.dev>
References: <499529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499529#issuecomment-4062957602
X-GitHub-Login: ern775
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the latest commits, everything should be good to go now.
Thank you for being patient with the constant pings, we had a weird workflow but it's been changed.

The main advantages of building from source for this is:
- Support for x86_64-darwin which upstream doesn't provide as far as I know
- Ticking off wire-desktop from #296939

and the main disadvantage is failing builds on darwin with `sandbox = true`, this is due to #415328.
We don't know if this could be fixed or mitigated at the very least. If this is important to you or you know how it could be fixed, do let us know.

However, I could only test the most basic functionality (running `wire-desktop --version`) of the outputs for platforms other than x86_64-linux as we don't have machines to test them with, if possible checking further functionality would be appriciated.

Other than that, I tried to explain all steps of the build with comments, if there's anything that isn't clear or you have nitpicks in general we'd be happy to change them.
