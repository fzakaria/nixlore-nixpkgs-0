From: "tr3foil" <tr3foil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stump: fix meta.platforms
Date: Thu, 10 Sep 2026 20:17:28 +0000
Message-ID: <561429.c5624870633@nixpkgs.nixlore.dev>
In-Reply-To: <561429@nixpkgs.nixlore.dev>
References: <561429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561429#issuecomment-5624870633
X-GitHub-Login: tr3foil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't have other machines than x86_64-linux. So the platforms in the nix package are those I can test and more importantly debug. If you want to support more platforms, please add yourself as maintainer too.

I've added myself to maintainers.

Should I also limit `meta.platforms` to just `x86_64-linux` and `aarch64-linux` (the hardware I have)? I didn't think limiting platforms like that was customary, but I suppose ultimately it's up to the maintainers of each package.

Otherwise, I'm happy to attempt troubleshooting any hypothetical future issues on other hardware using binfmt, vms, etc. Or adding them to `meta.badPlatorms`. :sweat_smile:
