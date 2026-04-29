From: "skykanin" <skykanin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ani-cli: 4.11 -> 4.13
Date: Wed, 29 Apr 2026 15:57:21 +0000
Message-ID: <511771.c4345374119@nixpkgs.nixlore.dev>
In-Reply-To: <511771@nixpkgs.nixlore.dev>
References: <511771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511771#issuecomment-4345374119
X-GitHub-Login: skykanin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As @71zenith pointed out this PR is missing the `openssl` runtime dependency. Futhermore ani-cli is currently broken at version 4.13 because of an [upstream bug](https://github.com/pystardust/ani-cli/issues/1695) that hasn't been fixed yet. I'll make a new PR when a new release is cut which includes the fix, hopefully version 4.14.
