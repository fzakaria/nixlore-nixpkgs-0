From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-25.11] openvswitch: 3.6.1 -> 3.6.2
Date: Thu, 12 Feb 2026 15:58:13 +0000
Message-ID: <489828.c3891785429@nixpkgs.nixlore.dev>
In-Reply-To: <489828@nixpkgs.nixlore.dev>
References: <489828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489828#issuecomment-3891785429
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests appear to be flaky. Passed on second run. I'll have to retry later when I'm not doing remote builds (because nix doesn't support check/rebuild on remote builders)
```
openvswitch-aarch64-linux> ERROR: 2709 tests were run,
openvswitch-aarch64-linux> 2 failed unexpectedly.
openvswitch-aarch64-linux> 10 tests were skipped.
openvswitch-aarch64-linux> ## -------------------------- ##
openvswitch-aarch64-linux> ## testsuite.log was created. ##
openvswitch-aarch64-linux> ## -------------------------- ##
openvswitch-aarch64-linux>
openvswitch-aarch64-linux> Please send 'tests/testsuite.log' and all information you think might help:
openvswitch-aarch64-linux>
openvswitch-aarch64-linux>    To: <bugs@openvswitch.org>
openvswitch-aarch64-linux>    Subject: [openvswitch 3.6.2] testsuite: 1240 2066 failed
openvswitch-aarch64-linux>
openvswitch-aarch64-linux> You may investigate any problem if you feel able to do so, in which
openvswitch-aarch64-linux> case the test suite provides a good starting point.  Its output may
openvswitch-aarch64-linux> be found below 'tests/testsuite.dir'.
openvswitch-aarch64-linux>
openvswitch-aarch64-linux> ## ----------------------------- ##
openvswitch-aarch64-linux> ## openvswitch 3.6.2 test suite. ##
openvswitch-aarch64-linux> ## ----------------------------- ##
openvswitch-aarch64-linux>
openvswitch-aarch64-linux> ofproto-dpif
openvswitch-aarch64-linux>
openvswitch-aarch64-linux> 1240: ofproto-dpif - mirroring, filter                FAILED (ofproto-dpif.at:5790)
openvswitch-aarch64-linux>
openvswitch-aarch64-linux> OVSDB -- ovsdb-server relay
openvswitch-aarch64-linux>
openvswitch-aarch64-linux> 2066: insert rows, delete rows by value - relay - standalone ok
openvswitch-aarch64-linux>
```
