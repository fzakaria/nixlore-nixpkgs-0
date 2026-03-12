From: "Elec3137" <Elec3137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/foot: add option xdg.serverAutostart, don't hardcode package
Date: Thu, 12 Mar 2026 14:05:14 +0000
Message-ID: <493708.c4047038303@nixpkgs.nixlore.dev>
In-Reply-To: <493708@nixpkgs.nixlore.dev>
References: <493708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493708#issuecomment-4047038303
X-GitHub-Login: Elec3137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think [3d78a33](https://github.com/NixOS/nixpkgs/commit/3d78a335d6c2af08736f6ba4d7eb5111e675cec3) should be a separate commit, so the squash and merge option wouldn't quite work.

I've squashed the commits into just those two, but somehow I managed to change the hash of the parent commit... oops

Ah, I just did `git rebase -i HEAD~9` instead of `git rebase -i HEAD~8`. Glad I copied the  branch before doing this :)
