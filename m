From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpd: move to pkgs/by-name
Date: Tue, 05 Aug 2025 10:07:55 +0000
Message-ID: <430697.c3154545240@nixpkgs.nixlore.dev>
In-Reply-To: <430697@nixpkgs.nixlore.dev>
References: <430697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430697#issuecomment-3154545240
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm too in favor of decoupling changes that can logically be decomposed, but in this case that's almost impossible - I wanted to get rid of the lines in all-packages.nix all at once and that forced me to do it all together.

I would say you should first get rid of `mpdWithFeatures`, then the remaining lines.

As it is, I agree with Sandro, this is not reviewable without a great deal of effort. I'd rather be able to first review the move to `mpd.overrides`, then the (presumably much simpler, likely just a few file renames) move to `pkgs/by-name`.
