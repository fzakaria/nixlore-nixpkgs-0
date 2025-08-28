From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptpad: 2025.3.0 -> 2025.6.0
Date: Thu, 28 Aug 2025 12:13:26 +0000
Message-ID: <434721.r3164545674@nixpkgs.nixlore.dev>
In-Reply-To: <434721@nixpkgs.nixlore.dev>
References: <434721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434721#pullrequestreview-3164545674
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have addressed most of the comments. What do you reckon should be the next steps and maybe implementation notes to get this merged? :)

Thanks for the fixes!

Unfortunately this doesn't work right now (as illustrated by the selenium test not loading the page properly) because of https://github.com/NixOS/nixpkgs/pull/434721/files#r2296449464 - so that would be the next point to address.

After that fixing the install-onlyoffice.sh check for later upgrades would be a bonus, but I reckon you've done enough so that can probably wait for later as far as I'm concerned.

If you don't have time to deal with the broken install then I can take a look and finish this over the weekend probably, maybe next one if not this one.
