From: "mBornand" <mBornand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiftPackages.swiftc: move NixCC flags implementation to its own file
Date: Mon, 23 Nov 2026 10:15:45 +0000
Message-ID: <591734.c7097700922@nixpkgs.nixlore.dev>
In-Reply-To: <591734@nixpkgs.nixlore.dev>
References: <591734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591734#issuecomment-7097700922
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For your info: It doesn't build see https://hydra.nixos.org/log/7xjgdswl1dprcal48l0pc5srvc903870-swiftc-bootstrap-6.4.0.drv

Reverting this commit fixes the build

The patch does not apply because the first hunk has the wrong size. I tried to change the patch by fixing just the line numbers, but then it fails later in the build, so I think there is another issue.
