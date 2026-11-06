From: "LashaKamadadze" <LashaKamadadze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] activitywatch: 0.13.2 -> 0.14.2
Date: Fri, 06 Nov 2026 14:23:06 +0000
Message-ID: <578526.c6687069324@nixpkgs.nixlore.dev>
In-Reply-To: <578526@nixpkgs.nixlore.dev>
References: <578526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578526#issuecomment-6687069324
X-GitHub-Login: LashaKamadadze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hey, heads up: i opened #583935, which moves qt6.qtbase and qt6.qtsvg in aw-qt from dependencies to buildInputs. they aren't python modules, and as dependencies they stay in the closure, so it saves 191 MiB. the qt wrapper still gets both.

it's 5 lines, so if you'd rather fold it in here, go ahead and i'll close mine. otherwise either one can go first and the rebase should be easy.
