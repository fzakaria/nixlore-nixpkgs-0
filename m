From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.arelle: 2.30.25 -> 2.37.59
Date: Sun, 21 Sep 2025 17:08:34 +0000
Message-ID: <444607.c3316126583@nixpkgs.nixlore.dev>
In-Reply-To: <444607@nixpkgs.nixlore.dev>
References: <444607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444607#issuecomment-3316126583
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright I pushed a commit that makes use of `lib.fix` to get rid of whatever crazy schenanigans were going on with those self references.

Also, I opted to use `command -v` (it is similar to `which`) for checking the gui executable.
