From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Build Failures with CMake 4
Date: Sun, 12 Oct 2025 15:58:39 +0000
Message-ID: <445447.c3394756669@nixpkgs.nixlore.dev>
In-Reply-To: <445447@nixpkgs.nixlore.dev>
References: <445447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445447#issuecomment-3394756669
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If there is many submodules making patches unviable, then yes, cmake flag is okay.
But can't we update it to an `-unstable` version instead? If it has meaningfully diverged from upstream, i'd prefer catching up instead of stacking patches. The `-unstable` version would also be compatible with cmake 4.
