From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvdpau-va-gl: 0.4.2 -> 0.4.2-unstable-2025-05-18
Date: Fri, 10 Oct 2025 17:06:13 +0000
Message-ID: <450735.r3324833941@nixpkgs.nixlore.dev>
In-Reply-To: <450735@nixpkgs.nixlore.dev>
References: <450735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450735#pullrequestreview-3324833941
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build failing for me when merged, seems to be conflicting with another CMake 4 fix.

```
┃ error: build of '/nix/store/84048i4ayj3fhih78jhzhhz77m4zsm28-libvdpau-va-gl-0.4.2-unstable-2025-05-18.drv' on 'ssh://…'
┃        > patching file CMakeLists.txt
┃        > Hunk #1 FAILED at 1.
┃        > Hunk #2 FAILED at 11.
┃        > 2 out of 2 hunks FAILED -- saving rejects to file CMakeLists.txt.rej
┃        > patching file src/CMakeLists.txt
┃        > Reversed (or previously applied) patch detected!  Assume -R? [n]
┃        > Apply anyway? [n]
┃        > Skipping patch.
┃        > 1 out of 1 hunk ignored -- saving rejects to file src/CMakeLists.txt.rej
```
