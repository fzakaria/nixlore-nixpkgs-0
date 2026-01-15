From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: use tags instead of rev, remove unnecessary string interpolation
Date: Thu, 15 Jan 2026 22:52:15 +0000
Message-ID: <473846.c3757270737@nixpkgs.nixlore.dev>
In-Reply-To: <473846@nixpkgs.nixlore.dev>
References: <473846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473846#issuecomment-3757270737
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow that is crazy! TIL

srcbot was supposed to catch this but based on this blogpost it looks like srcbot won't catch FODs that have something within them that changed that isn't in $out. I wonder if there's a way to iterate all FODs and look more deeply at their attributes to catch stuff like this.
