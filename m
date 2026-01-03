From: "dwagenk" <dwagenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mosquitto: use uid/gid instead of user/group
Date: Sat, 03 Jan 2026 13:12:54 +0000
Message-ID: <474136.c3707047678@nixpkgs.nixlore.dev>
In-Reply-To: <474136@nixpkgs.nixlore.dev>
References: <474136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474136#issuecomment-3707047678
X-GitHub-Login: dwagenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I observed the same problem as described in #474135 and can confirm this PR fixes it.

Tested on my laptop:
- `x86_64-linux`
- `system.etc.overlay = true`

So a :+1: from my side for this PR
