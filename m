From: "Xophmeister" <Xophmeister@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Improve chicken and egg cross compilation
Date: Fri, 09 Oct 2026 20:51:21 +0000
Message-ID: <571984.rc4234446667@nixpkgs.nixlore.dev>
In-Reply-To: <571984.patch.93db0da9bf95@nixpkgs.nixlore.dev>
References: <571984@nixpkgs.nixlore.dev> <571984.patch.93db0da9bf95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571984#discussion_r4234446667
X-GitHub-Login: Xophmeister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/chicken/common/cross-chicken-install-5.patch b/pkgs/development/compilers/chicken/common/cross-chicken-install-5.patch

This, and likewise `cross-chicken-install-6.patch` -- which is almost identical -- are rather large and will need refreshing on every release bump.

The `.target`-suffix change looks like a real upstream inconsistency. It's probably worthwhile reporting this to [chicken-hackers](https://lists.nongnu.org/mailman/listinfo/chicken-hackers) or bugs.call-cc.org, even if it's carried by Nixpkgs for the time being.
