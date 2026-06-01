From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beamPackages.rebar3: patch to fix OTP 29 support
Date: Mon, 01 Jun 2026 13:50:03 +0000
Message-ID: <526726.c4593206094@nixpkgs.nixlore.dev>
In-Reply-To: <526726@nixpkgs.nixlore.dev>
References: <526726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526726#issuecomment-4593206094
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

next failure is
```
rebar3> %%% rebar_xref_SUITE ==>
rebar3> Failure/Error: ?assert(lists : member ( { SomeMod , notavailable , 1 } , UndefFuns ))
rebar3>   expected: true
rebar3>        got: false
rebar3>       line: 196
rebar3> ...
rebar3> EXPERIMENTAL: Writing retry specification at /nix/var/nix/builds/nix-80060-434481250/source/_build/test/logs/retry.spec
```
