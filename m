From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ezquake: fix build
Date: Wed, 25 Mar 2026 01:16:13 +0000
Message-ID: <503208.r4003347301@nixpkgs.nixlore.dev>
In-Reply-To: <503208@nixpkgs.nixlore.dev>
References: <503208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503208#pullrequestreview-4003347301
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just looked into it and this is one solution, but I also found `minizip-ng`, which has the following "patch": https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/mi/minizip-ng/package.nix#L63-L65

wouldn't porting this to `minizip` be a better solution? are there any reasons not to do that?
