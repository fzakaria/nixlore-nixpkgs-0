From: "aeshakhzod" <aeshakhzod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] element-{desktop,web-unwrapped}: 1.12.30 -> 1.12.33, use electron 44
Date: Tue, 27 Oct 2026 04:13:13 +0000
Message-ID: <576521.c6433571666@nixpkgs.nixlore.dev>
In-Reply-To: <576521@nixpkgs.nixlore.dev>
References: <576521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576521#issuecomment-6433571666
X-GitHub-Login: aeshakhzod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we did the 2 approach in our fork, you can check out if interested: https://git.oss.uzinfocom.uz/uchar/web/commit/a2b1816925c42b97905fda4f3f4f7ba3a6a4a41a

we took element-call from https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/el/element-call/package.nix and replaced versions and hashes to match the upstream pinned refs

not quite liked the hard-coded mkdir and cp at lines 45 and 47, nonetheless it worked for us

also we refactored out faketty, so nix build -L shows logs as they appear, not once after it is finished (pinging guys at https://github.com/nrwl/nx/issues/22445 for a workaround)
