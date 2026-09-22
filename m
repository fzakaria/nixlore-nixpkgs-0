From: "trungfinity" <trungfinity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] borgbackup: 1.4.4 -> 1.4.5
Date: Tue, 22 Sep 2026 04:07:17 +0000
Message-ID: <558692.c5771058632@nixpkgs.nixlore.dev>
In-Reply-To: <558692@nixpkgs.nixlore.dev>
References: <558692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558692#issuecomment-5771058632
X-GitHub-Login: trungfinity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda I pushed 34d4c163 disabling the 5 emborg tests that were failing due to the borgbackup 1.4.5 behavior change (same root cause as #543360 on master) — reproduced outside Nix to confirm it's a borg change, not a build issue. Could you take another look when you have a chance?
