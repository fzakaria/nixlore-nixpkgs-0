From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidromePlugin.audiomuseai: v8 -> v10
Date: Sun, 04 Oct 2026 02:39:57 +0000
Message-ID: <566599.c5975860011@nixpkgs.nixlore.dev>
In-Reply-To: <566599@nixpkgs.nixlore.dev>
References: <566599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566599#issuecomment-5975860011
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> welp, I don't know, my previous hypothesis about the "package" just being a file with nothing to "build" must be the correct interpretation? it's weird because when it was added a rebuild was triggered : [#522214 (comment)](https://github.com/NixOS/nixpkgs/pull/522214#issuecomment-4498249761)

Try adding `-a pkgsCross.wasi32.navidromePlugins.audiomuseai` to the nixpkgs review command. Guessing it’s not realizing it needs to build from pkgsCross
