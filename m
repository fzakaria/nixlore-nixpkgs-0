From: "fifty-six" <fifty-six@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: enable startSession for run0
Date: Wed, 16 Sep 2026 03:07:59 +0000
Message-ID: <553446.c5691446378@nixpkgs.nixlore.dev>
In-Reply-To: <553446@nixpkgs.nixlore.dev>
References: <553446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553446#issuecomment-5691446378
X-GitHub-Login: fifty-six
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay I can actually repro this now which is strange because I'm sure I had tested this earlier with this? The error was different before this too - it was with the user session manager not being there _at all_ instead of this dbus bit. I'll put a PR in a bit to fix, thanks for the catch. I wonder if something changed?
