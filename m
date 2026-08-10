From: "sophiebsw" <sophiebsw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] archon-lite: 9.4.36 -> 9.5.0
Date: Mon, 10 Aug 2026 20:21:42 +0000
Message-ID: <550958.c5245517261@nixpkgs.nixlore.dev>
In-Reply-To: <550958@nixpkgs.nixlore.dev>
References: <550958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550958#issuecomment-5245517261
X-GitHub-Login: sophiebsw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Diff checks out as the necessary differences between stable channel release and the packaging changes made on the unstable channel. Sadly it seems we will need to follow through with the manual backports for this until 26.11, but it shouldn't be too many version bumps if one dares hope.

I just wish they'd stop immediately blocking the old version once a new one drops. But that's also why I wanted the finalAttrs thing to make it easier to override the version given the unavoidable wait time with landing the new versions.
