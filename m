From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ahk_x11
Date: Wed, 29 Oct 2025 19:35:30 +0000
Message-ID: <456799.c3463516549@nixpkgs.nixlore.dev>
In-Reply-To: <456799@nixpkgs.nixlore.dev>
References: <456799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456799#issuecomment-3463516549
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is due to hugopl/gi-crystal#188 (actually hugopl/harfbuzz.cr#1). It should have been fixed in the gi-crystal upstream, but AHK_X11 has not bumped the dependency:

https://github.com/phil294/AHK_X11/blob/1.0.6/shard.lock#L23-L25

I will notify the upstream developer about this.
