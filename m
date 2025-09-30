From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] windows: makeScope -> makeScopeWithSplicing
Date: Tue, 30 Sep 2025 17:48:33 +0000
Message-ID: <447492.c3353223177@nixpkgs.nixlore.dev>
In-Reply-To: <447492@nixpkgs.nixlore.dev>
References: <447492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447492#issuecomment-3353223177
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It may only matter for `pkgs/top-level/all-package` but I recall a discussion about how packages should be accessed in all-packages through `__splicedPackages`. It may not apply here since the packages are already spliced when they are passed in to the windows pkgset file. I'm no expert on splicing though.
