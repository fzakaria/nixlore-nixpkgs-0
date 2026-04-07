From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-required-mounts: support deep symlinks; refactor & test
Date: Tue, 07 Apr 2026 17:42:14 +0000
Message-ID: <500971.c4201061712@nixpkgs.nixlore.dev>
In-Reply-To: <500971@nixpkgs.nixlore.dev>
References: <500971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500971#issuecomment-4201061712
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok there are pipeline errors because i used `lib.fileset` to filter everything that does not belong to the app and its tests. As the error message suggests, instead of filtering the app should go into a subfolder.

As the app has only been touched 3 times in the last 2 years i would rather drop the git history and go back to the subfolder. This way, the closure .py and .nix files and everything else does not become part of the package closure.

Please advise.
