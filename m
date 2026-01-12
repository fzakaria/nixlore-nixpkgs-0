From: "Jackaed" <Jackaed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] rocmPackages: 6.4.3 -> 7.0.2
Date: Mon, 12 Jan 2026 14:43:21 +0000
Message-ID: <469378.c3738896618@nixpkgs.nixlore.dev>
In-Reply-To: <469378@nixpkgs.nixlore.dev>
References: <469378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469378#issuecomment-3738896618
X-GitHub-Login: Jackaed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> any way to test rocm 7.0.2 out? ;p

You can use this PR as a patch on your nix flake, however I tried to use this PR to get zluda 6 on my system and the compilation process didn't finish even when ran overnight, and used 100gb of (in my case, 75% virtual) memory. Probably better just wait for this to get merged, unfortunately (unless you happen to have a supercomputer to hand).
