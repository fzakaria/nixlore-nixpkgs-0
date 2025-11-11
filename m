From: "robertkirkman" <robertkirkman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: megacmd: Crash after typing commands
Date: Tue, 11 Nov 2025 17:12:28 +0000
Message-ID: <459126.c3517940241@nixpkgs.nixlore.dev>
In-Reply-To: <459126@nixpkgs.nixlore.dev>
References: <459126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459126#issuecomment-3517940241
X-GitHub-Login: robertkirkman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@robertkirkman](https://github.com/robertkirkman) did you see this issue on the latest megacmd?

Yes, I did, using `megacmd` built from this source archive: https://github.com/meganz/MEGAcmd/archive/refs/tags/2.3.0_Win.tar.gz

(despite the name "Win" in the tag, version 2.3.0 appears, at least to me, to build and run on UNIX-like operating systems without the need to remove any Windows-related changes, as long as the CMake configuration step is configured using the `-DUSE_READLINE=ON` argument)
