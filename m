From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: Fix RiscV cross-compilation
Date: Sat, 11 Oct 2025 10:49:54 +0000
Message-ID: <450961.c3393201152@nixpkgs.nixlore.dev>
In-Reply-To: <450961@nixpkgs.nixlore.dev>
References: <450961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450961#issuecomment-3393201152
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suggest to use `fetchPatch` here and get the patch directly from upstream, unless the local version has additional modifications

Thanks, this is what I usually prefer but last time some reviewer advised me to bundle the patch into the commit in case the upstream link changes or get removed. What do you think is the correct way to do this?
