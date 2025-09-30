From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs: remove optional builtins prefixes from prelude functions
Date: Tue, 30 Sep 2025 19:15:10 +0000
Message-ID: <447404.c3353478442@nixpkgs.nixlore.dev>
In-Reply-To: <447404@nixpkgs.nixlore.dev>
References: <447404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447404#issuecomment-3353478442
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I went through the rebuilds -- there's one error, `pkgs/tools/package-management/lix/revert-toml11-bump.patch`, but other than that they're all OK.

Great catch! I reverted this in the new commit "lixPackageSets.git: revert removal of builtins prefixes in patch".

> There are a couple minor regressions (not in this PR, in the tree) around changes that #301014 introduced.
>
> Anything that uses `./.` as `src` will get an unintentional rebuild with refactoring.

Should this PR target the `staging` branch instead of `master` then?

For reference, this PR is marked as draft according to https://github.com/NixOS/nixpkgs/pull/447402#issuecomment-3353342132.
