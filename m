From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs: remove optional builtins prefixes from prelude functions
Date: Tue, 30 Sep 2025 19:17:49 +0000
Message-ID: <447404.c3353485819@nixpkgs.nixlore.dev>
In-Reply-To: <447404@nixpkgs.nixlore.dev>
References: <447404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447404#issuecomment-3353485819
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should this PR target the `staging` branch instead of `master` then?

No, this PR had <100 rebuilds so master is fine (it now only has 4). It was just worth mentioning that what should be a no-op refactor had _any_ rebuilds at all.
