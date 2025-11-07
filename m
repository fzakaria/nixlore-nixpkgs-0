From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squashfsTools: 4.7.2 -> 4.7.3
Date: Fri, 07 Nov 2025 19:57:20 +0000
Message-ID: <459013.c3504634522@nixpkgs.nixlore.dev>
In-Reply-To: <459013@nixpkgs.nixlore.dev>
References: <459013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459013#issuecomment-3504634522
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The GitHub release also mentions:

> Note: please download squashfs-tools-4.7.3.tar.gz, not the auto-generated files. The [.gitattributes](https://github.com/plougher/squashfs-tools/blob/master/.gitattributes) file unexpectedly deleted README.md in Documentation/4.7.3 in addition to the top-level README.md. The squashfs-tools-4.7.3.tar.gz has this fixed.

As far as I’m aware `fetchFromGitHub` does fetch the auto-generated tarball, though I don’t think that `README.md` is relevant for us.
