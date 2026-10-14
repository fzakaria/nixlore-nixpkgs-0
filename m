From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/tests: implement X11 for nspawn; nixos/tests/firefox*: migrate to nspawn
Date: Wed, 14 Oct 2026 15:39:54 +0000
Message-ID: <543078.c6172164145@nixpkgs.nixlore.dev>
In-Reply-To: <543078@nixpkgs.nixlore.dev>
References: <543078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543078#issuecomment-6172164145
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tried it out myself and also caught up with the previous pr comments. This is amazing! 

As we get more and more complexity in, i'd love to see more pure functions that have nice unit tests (and doctests, ideally. for example with the key mappings, this would be at the . But i can help do that in a followup PR, as these changes come with some frequently run and complex enough tests that help us proving that everything is still working when change stuff in the future.

@Ma27 @jfly how controversial is it to just merge as is now in your opinion (after the valuable review&changes) that already happened?
