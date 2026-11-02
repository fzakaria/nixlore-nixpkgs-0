From: "Nivalux" <Nivalux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] syncthing: 2.1.3 -> 2.1.7
Date: Mon, 02 Nov 2026 12:32:59 +0000
Message-ID: <582191.r5736605828@nixpkgs.nixlore.dev>
In-Reply-To: <582191@nixpkgs.nixlore.dev>
References: <582191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582191#pullrequestreview-5736605828
X-GitHub-Login: Nivalux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 582191 --tests`
Commit: `d163fcf55ebc23407fbaebfd8fe5c8a507a78140`

---
### `x86_64-linux`

  ✅ 6 tests built:

- syncthing.tests.syncthing-init (syncthing-relay.tests.syncthing-init)
- syncthing.tests.syncthing-no-settings (syncthing-relay.tests.syncthing-no-settings)
- syncthing.tests.syncthing (syncthing-relay.tests.syncthing)
- syncthing.tests.syncthing-guiPasswordFile (syncthing-relay.tests.syncthing-guiPasswordFile)
- syncthing.tests.syncthing-guiPassword (syncthing-relay.tests.syncthing-guiPassword)
- syncthing.tests.syncthing-relay (syncthing-relay.tests.syncthing-relay)

  ✅ 5 packages built:

- syncthing
- syncthing-discovery
- syncthing-relay
- syncthingtray-minimal
- syncthingtray

Saw the same warning as you reported at https://github.com/NixOS/nixpkgs/issues/582208 during the test. That should be unrelated to this package update though.

Reviewed-by: Nivalux <Nivalux@users.noreply.github.com>
