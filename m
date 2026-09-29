From: "aaravrav" <aaravrav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc4: init at 3.0.24-unstable-2026-10-07
Date: Tue, 29 Sep 2026 14:00:08 +0000
Message-ID: <558714.c5891830142@nixpkgs.nixlore.dev>
In-Reply-To: <558714@nixpkgs.nixlore.dev>
References: <558714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558714#issuecomment-5891830142
X-GitHub-Login: aaravrav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have already done that, it's currently compiling on my machine

```nix
  env = {
    # Protobuf's Abseil requires C++20 when built with GCC 16's default
    # which is the case at the time of this comment being written
    #
    # We can comment this override out when upstream selects a
    # compatible standard itself
    #
    # Remove completely if upstream adds a mechanism equivalent to
    # CMake’s transitive compile-feature requirements since it
    # won't be needed then
    #
    # Reassess and change the override standard accordingly if another mismatch occurs
    CXXFLAGS = "-std=c++20";
 ```
