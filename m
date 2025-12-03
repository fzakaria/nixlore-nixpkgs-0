From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-confinement: Fix with template units
Date: Wed, 03 Dec 2025 14:23:26 +0000
Message-ID: <464709.c3607111628@nixpkgs.nixlore.dev>
In-Reply-To: <464709@nixpkgs.nixlore.dev>
References: <464709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464709#issuecomment-3607111628
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I compared the tests and I think the difference between them is that my initial test has the 1st client exit before the 2nd client calls fortune. Your test has all clients call fortune, and only then do they all exit.

You're right, that is the one thing I overlooked in my implementation. Thanks! Will update the test later today.
