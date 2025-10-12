From: "leiserfg" <leiserfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Build Failures with CMake 4
Date: Sun, 12 Oct 2025 15:50:27 +0000
Message-ID: <445447.c3394738218@nixpkgs.nixlore.dev>
In-Reply-To: <445447@nixpkgs.nixlore.dev>
References: <445447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445447#issuecomment-3394738218
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LordGrimmauld  I'm trying to fix it for glslviewer, but this one points to a version of the code that is very far from the current master, so it does not make much sense to make a PR for it IMHO. Also it has a bunch of sub-modules with the same problem. Is it fine if I use the cmake flags in that one?

(Using the cmake flag works, I already tested it, I just wanna know if the pr will be accepted).
