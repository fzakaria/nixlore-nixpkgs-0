From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] firefox-beta-unwrapped: 150.0b9 -> 151.0b9
Date: Thu, 14 May 2026 17:26:48 +0000
Message-ID: <519695.c4453075977@nixpkgs.nixlore.dev>
In-Reply-To: <519695@nixpkgs.nixlore.dev>
References: <519695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519695#issuecomment-4453075977
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke because staging-next has apple-sdk.version>=26.4 and therefore didn't apply this. 

It would have broken without another revert in buildMozillMach on master, so the authors used the wrong workaround for their problems.
