From: "zackw" <zackw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-${version}-modules: postBuild doesn't handle monolithic kernels correctly
Date: Sat, 05 Dec 2026 17:33:03 +0000
Message-ID: <598031.c7442266929@nixpkgs.nixlore.dev>
In-Reply-To: <598031@nixpkgs.nixlore.dev>
References: <598031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/598031#issuecomment-7442266929
X-GitHub-Login: zackw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`system.modulesTree = lib.mkForce []` is _not_ an effective workaround.
