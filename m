From: "ExplorerRay" <ExplorerRay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apptainer: run container meets unknown userid
Date: Sun, 03 Aug 2025 04:43:05 +0000
Message-ID: <429302.c3146978337@nixpkgs.nixlore.dev>
In-Reply-To: <429302@nixpkgs.nixlore.dev>
References: <429302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429302#issuecomment-3146978337
X-GitHub-Login: ExplorerRay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I disable the `LD_LIBRARY_PATH` setting, and run `apptainer` only causes `FATAL:   Couldn't determine user account information: user: unknown userid <UID>` (even `apptainer --version` is also not available).

Using `strace` will find that apptainer can't find `libnss_sss.so.2`.
