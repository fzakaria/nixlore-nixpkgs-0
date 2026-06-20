From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tidal-cycles-full: Init at 1.10.1.
Date: Sat, 20 Jun 2026 23:17:47 +0000
Message-ID: <533684.c4760274238@nixpkgs.nixlore.dev>
In-Reply-To: <533684@nixpkgs.nixlore.dev>
References: <533684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533684#issuecomment-4760274238
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Usually when we package something and a bunch of dependencies needed to make it usable we do so under a -full name to distinguish it from "just the one thing." I'm inclined to just pick tidal-cycles if all this stuff is needed to get it working. If not, tidal-cycles-full with whatever the more complete set of packages is works. 

See also, dwarf-fortress vs dwarf-fortress-full (+dfhack, therapist, soundsense) and android-studio/-full (+SDKs) which are both the same pattern.
