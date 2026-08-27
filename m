From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration: restart units that see a stale /etc when using etc-overlay
Date: Thu, 27 Aug 2026 21:47:15 +0000
Message-ID: <556436.c5445608713@nixpkgs.nixlore.dev>
In-Reply-To: <556436@nixpkgs.nixlore.dev>
References: <556436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556436#issuecomment-5445608713
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes sense. I don't believe I have anything that is effected by this, I generally just bind mount all of etc ro as it is the least fussy to get  nameres working, like here. But the changes do look good to me by eye (and the tests).
https://github.com/RossSmyth/nixpkgs/blob/fe04ce0773fe281c6be5824c4cfd830ef0848d46/nixos/modules/services/misc/servarr/lidarr.nix#L129-L132
