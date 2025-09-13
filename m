From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bcachefs: add boot.bcachefs.package
Date: Sat, 13 Sep 2025 19:02:21 +0000
Message-ID: <442667.c3288739817@nixpkgs.nixlore.dev>
In-Reply-To: <442667@nixpkgs.nixlore.dev>
References: <442667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442667#issuecomment-3288739817
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those who want to keep using the in kernel Bcachefs implementation (as of 6.16), should be fine with the current release tags of tools.

Upgrading tools to a untagged commit may result in regressions/bugs, we should not be shipping such code by default. 

Which is why I would like to move to a wine stable, wine unstable like solution. Needless to say, zfs on NixOS already implements this structure.
