From: "stefanboca" <stefanboca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.tokenspeed-mla: 0.1.5 -> 0.1.0
Date: Wed, 16 Sep 2026 04:01:34 +0000
Message-ID: <563508.c5691839838@nixpkgs.nixlore.dev>
In-Reply-To: <563508@nixpkgs.nixlore.dev>
References: <563508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563508#issuecomment-5691839838
X-GitHub-Login: stefanboca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you double-check this version downgrade? The pinned commit is unchanged appears to be version `0.1.5`, while the latest published tag is `0.1.0`. The commit history also seems to contain version 0.2.9 here: https://github.com/lightseekorg/tokenspeed/commit/e314e5ffbf83d930bbbc4a27447ef4262652a2d9

I wonder whether nix-update may have selected the latest tag rather than the latest version in the commit history.
