From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tsx: update homepage
Date: Fri, 10 Jul 2026 12:02:54 +0000
Message-ID: <538881.c4935061779@nixpkgs.nixlore.dev>
In-Reply-To: <538881@nixpkgs.nixlore.dev>
References: <538881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538881#issuecomment-4935061779
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

_(while i left to eat i had 3 more hosts test the build, all failed with the same error)_

While many builders in nixpkgs set `doCheck = true`, `stdenv.mkDerivation` does not. Furthermore nixpkgs-review tests the PR after merging on top of master, which may have introduced some error.
