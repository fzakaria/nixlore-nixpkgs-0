From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] cygwin: add as a cross-compilation target, and get hello to build
Date: Tue, 23 Sep 2025 18:45:31 +0000
Message-ID: <444470.rc2373171968@nixpkgs.nixlore.dev>
In-Reply-To: <444470.rc2369286692@nixpkgs.nixlore.dev>
References: <444470@nixpkgs.nixlore.dev> <444470.rc2369286692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444470#discussion_r2373171968
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/patches/cygwin-remove-unix-define.patch b/pkgs/development/compilers/gcc/patches/cygwin-remove-unix-define.patch

Embarrassingly, I wasn't able to reproduce this infinite recursion after rebasing, and I lost track of the exact working tree state I had at the time, so I've just taken out `buildPackages`, but kept the email fetches.
