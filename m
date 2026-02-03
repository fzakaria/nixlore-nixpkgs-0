From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDubPackage: fix flag arrays not being expanded correctly
Date: Tue, 03 Feb 2026 23:30:52 +0000
Message-ID: <486535.c3844360040@nixpkgs.nixlore.dev>
In-Reply-To: <486535@nixpkgs.nixlore.dev>
References: <486535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486535#issuecomment-3844360040
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not very experienced in bash array stuff.
As you noticed, I failed to properly migrate from nix to bash in https://github.com/NixOS/nixpkgs/pull/344744

I don't know how to use `__structuredAttrs` so I can't really so anything about whether it's better or not.

Does the current solution work with and without `__structuredAttrs`?
If yes, that's the ideal solution IMO, because the dub hooks are allowed to be used separately, without using buildDubPackage directly, and in those situations it's not guaranteed that `__structuredAttrs` is on.
