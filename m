From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Add sysupdated flag
Date: Wed, 27 Aug 2025 17:40:19 +0000
Message-ID: <437589.c3229139907@nixpkgs.nixlore.dev>
In-Reply-To: <437589@nixpkgs.nixlore.dev>
References: <437589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437589#issuecomment-3229139907
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, sysupdate is interesting, but what would be the use case? This looks like the classic generation switching of more traditional atomic distros, i don't quite see how nixos would benefit. Now if the argument was to have this for non-nixos nix package installations, then okay. And i might well be overlooking some detail - the man page mentions portable services for example, and i have not read up on them yet. Still i'd appreciate some more explanation about why we would want this.

Further: This PR adds the override interface, but does not actually make use of the flag. It should probably be passed to `mesonFlags` somewhere.
