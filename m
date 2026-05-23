From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] owl: fix build with gcc 15
Date: Sat, 23 May 2026 19:57:40 +0000
Message-ID: <522833.c4526386977@nixpkgs.nixlore.dev>
In-Reply-To: <522833@nixpkgs.nixlore.dev>
References: <522833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522833#issuecomment-4526386977
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good catch! I only checked the reverse dependencies in nixpkgs. And FWICT, owl is the only open AWDL reimplementation out there atm.

OpenDrop also looks unmaintained upstream (and in nixpkgs) and looking at their [issue tracker](https://github.com/seemoo-lab/opendrop/issues), I'm not sure it's still functional. It still builds on Hydra though, so we shouldn't drop it before branch-off.

How about we fix owl one last time for 26.05 and then drop both after branch-off?
