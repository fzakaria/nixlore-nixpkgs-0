From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.gcsfs: 2026.1.0 -> 2026.3.0
Date: Fri, 27 Mar 2026 20:14:15 +0000
Message-ID: <504196.c4145005969@nixpkgs.nixlore.dev>
In-Reply-To: <504196@nixpkgs.nixlore.dev>
References: <504196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504196#issuecomment-4145005969
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What about other packages in the fsspec ecosystem? E.g. fsspec-xrootd or sshfs, do they have to be updated together.

FYI: `gcsfs` releases track `fsspec` per its [changelog](https://raw.githubusercontent.com/fsspec/gcsfs/2026.2.0/docs/source/changelog.rst). `sshfs` is behind (2025.11.0). `fsspec-xrootd` has its own release cycle (currently 0.5.2).
