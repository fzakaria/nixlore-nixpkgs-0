From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Add alternative init system backends and NixOS compatibility toggles for FreeBSD systems
Date: Sat, 19 Sep 2026 13:23:05 +0000
Message-ID: <564014.c5742228225@nixpkgs.nixlore.dev>
In-Reply-To: <564014@nixpkgs.nixlore.dev>
References: <564014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564014#issuecomment-5742228225
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like a design discussion before more implementation. Was the direction here agreed with anyone maintaining   
lib/services? Please open an issue or document covering the system.initSystem model and how backend translation is meant to work, also getting clarity with the maintainers of the individual subsystems involved.

Seperate from that I'd suggest splitting the PR, 2k+ lines of non-trivial change is almost un-reviewable for the different  maintainers involved.

Did you correctly tag all commits per the automation/AI policy. Currently only the last 2 have `Assisted-by:`
