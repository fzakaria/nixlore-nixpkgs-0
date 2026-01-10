From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Imapsync: 2.290 -> 2.314
Date: Sat, 10 Jan 2026 17:16:32 +0000
Message-ID: <471264.c3733238298@nixpkgs.nixlore.dev>
In-Reply-To: <471264@nixpkgs.nixlore.dev>
References: <471264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471264#issuecomment-3733238298
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm setting up imapsync to run on a daily systemd timer as its own user, and I get 

`Can't exec "ps": No such file or directory at /nix/store/pv4494qfd2rdc60ggg4rs2x2gsnl2dzr-imapsync-2.290/bin/.imapsync-wrapped line 18629` (and the same problem at some other lines). Should we add `procps` to the PATH via the wrapper? If this dependency hasn't changed in the new version that is.
