From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Build Failures with CMake 4
Date: Fri, 10 Oct 2025 13:52:18 +0000
Message-ID: <445447.c3390271131@nixpkgs.nixlore.dev>
In-Reply-To: <445447@nixpkgs.nixlore.dev>
References: <445447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445447#issuecomment-3390271131
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Feels like this change and everyone in here saying "nooo don't make `cmake3` and `cmake4` packages" is users like me being lied to about what nix is supposed to be and what it solves.

This is not really true: You can always pin old nixpkgs, and you can use different nixpkgs revisions for different packages. It is architecturally not viable to maintain an overly fractured ecosystem. If some user wants that, they are free to do so themselves, but the maintenance burden should not fall on nixpkgs maintainers.

> Nix cannot dictate to random projects about their dependencies

Indeed we can't. But we *can* open an issue upstream, and open a PR upstream fixing it. The freedom to submit patches is an important part of open source software. Noone is dictating anything here. Of course, freedom to create derivative works also then includes nixpkgs authoring and shipping our own patches (e.g. for cmake compat).

Side note: Gentoo did this switch before us, and i do expect arch and fedora to follow in the very near  future.
