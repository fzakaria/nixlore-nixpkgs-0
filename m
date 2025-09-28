From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/syncthing: add guiPasswordFile option, add and move Syncthing tests
Date: Sun, 28 Sep 2025 14:08:14 +0000
Message-ID: <446197.c3343493692@nixpkgs.nixlore.dev>
In-Reply-To: <446197@nixpkgs.nixlore.dev>
References: <446197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446197#issuecomment-3343493692
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to get stuck on the `syncthing-many-devices` test for me, checking Hydra reveals that this test has been failing for a good couple months now: <https://hydra.nixos.org/build/308267277>, and the test failing has been mentioned before: <https://github.com/NixOS/nixpkgs/pull/436432#pullrequestreview-3157344506>, so that shouldn't affect this PR but it's worth mentioning. CC @doronbehar, you're listed as the maintainer of that test?

Anyways, commenting out `syncthing-many-devices` in the syncthing package's tests allows all the tests to pass successfully, so everything else seems to works fine. Maybe I should comment it out in this PR as well? Not sure.
