From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-continuwuity: make rocksdb overridable
Date: Tue, 28 Jul 2026 01:42:38 +0000
Message-ID: <542340.c5098921824@nixpkgs.nixlore.dev>
In-Reply-To: <542340@nixpkgs.nixlore.dev>
References: <542340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542340#issuecomment-5098921824
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you extract the package into its own file, then you could remove the intermediate binding and instead set `rocksdb = callPackage ./rocksdb.nix {};`. It's the same end result, but cleans up the main package a bit.
