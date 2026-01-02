From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] librewolf-bin-unwrapped: adopt, bump
Date: Fri, 02 Jan 2026 17:42:13 +0000
Message-ID: <475582.c3705893955@nixpkgs.nixlore.dev>
In-Reply-To: <475582@nixpkgs.nixlore.dev>
References: <475582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475582#issuecomment-3705893955
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should strive to do better overall and not worse.

Already covered that. lw-bin can be maintained far better than lw has been, if this pr is merged. In fact, I refuse to use the from-source variant due to the bad state of maintenance - at one point the lw patches weren't even being applied at all!

This is not about bypassing policy, this is about consistency; if lw is kept then so should lw-bin and if lw-bin is removed then so should lw, for the same reasons. (I'd even prefer keeping lw-bin and removing lw for the reason above, but people get antsy about `sourceProvenance`.)
