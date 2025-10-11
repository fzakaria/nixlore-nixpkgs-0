From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrow-cpp: 20.0.0 -> 22.0.0, python3Packages.pyarrow: 20.0.0 -> 22.0.0
Date: Sat, 11 Oct 2025 19:35:45 +0000
Message-ID: <426611.c3393614820@nixpkgs.nixlore.dev>
In-Reply-To: <426611@nixpkgs.nixlore.dev>
References: <426611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426611#issuecomment-3393614820
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Hi! `arrow-cpp` will soon fail to build on `staging-next` because it uses an old mimalloc version, which sets the CMake minimum version to 3.0. That is not supported by CMake 4 and, thus, the build will fail (see #445447).~~

~~This PR bumps the mimalloc version, skipping that problem altogether. So, it would be nice if this could be marked as "ready for review" :)~~

EDIT: Nevermind, it appears that this problem only affects arrow-cpp < 20.0.0, such as ceph's arrow-cpp version, which is unrelated to this PR, sorry.
