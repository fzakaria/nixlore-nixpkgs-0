From: "BugsAplenty" <BugsAplenty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libserial: init at 1.0.0-unstable-2025-09-02
Date: Fri, 27 Nov 2026 02:49:47 +0000
Message-ID: <570031.rc4715195862@nixpkgs.nixlore.dev>
In-Reply-To: <570031.rc4704891568@nixpkgs.nixlore.dev>
References: <570031@nixpkgs.nixlore.dev> <570031.rc4704891568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570031#discussion_r4715195862
X-GitHub-Login: BugsAplenty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libserial/package.nix b/pkgs/by-name/li/libserial/package.nix

@drupol I considered that, but v1.0.0 is the last tag and is 103 commits behind the commit I'm pinning, and it lacks the <cstdint> fix and the CMake options for docs, tests, and Python bindings. Pinning it would bring back the patch set I just removed, only for a tidier version label. I'll keep the unstable rev. I'll ask upstream to cut a release, and move to the tag once there is one.

@doronbehar I have applied the PR with `fetchpatch` as requested.
