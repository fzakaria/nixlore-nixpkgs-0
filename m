From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_python3Packages.opendal_0.46.0_=E2=86=92_0.?= =?utf-8?q?47.10?=
Date: Sun, 27 Sep 2026 11:00:41 +0000
Message-ID: <567427.c5855247709@nixpkgs.nixlore.dev>
In-Reply-To: <567427@nixpkgs.nixlore.dev>
References: <567427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/567427#issuecomment-5855247709
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I misspoke above: the `Cargo.lock` for the Python bindings is not present in GitHub, only in the PyPI sdist.

So we either keep vendoring it, or switch to fetching from PyPI, or some mixed solution: fetch sources from GitHub, but the lockfile from PyPI, although it doesn't seem worth it.
