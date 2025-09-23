From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] cygwin: add as a cross-compilation target, and get hello to build
Date: Tue, 23 Sep 2025 18:49:57 +0000
Message-ID: <444470.rc2373180975@nixpkgs.nixlore.dev>
In-Reply-To: <444470.rc2369345720@nixpkgs.nixlore.dev>
References: <444470@nixpkgs.nixlore.dev> <444470.rc2369345720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444470#discussion_r2373180975
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/windows/cygwin/after-autogen.patch b/pkgs/os-specific/windows/cygwin/after-autogen.patch

I dropped both of these before/after autogen patches and replaced with a much simpler fix-cross.patch, which patches the two .ac files and has comments explaining why.

This also fixed building of cygserver/utils/etc, so they no longer have to be disabled.

The winsup/configure.ac changes are still not quite ready for upstream, but I'm not quite sure how best to fix it, and it's a small change.
