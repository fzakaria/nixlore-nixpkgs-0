From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vikunja, vikunja-desktop 1.1.0 -> 2.0.0
Date: Wed, 25 Feb 2026 15:39:37 +0000
Message-ID: <494055.c3960165391@nixpkgs.nixlore.dev>
In-Reply-To: <494055@nixpkgs.nixlore.dev>
References: <494055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494055#issuecomment-3960165391
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI @kolaente you can add `-a vikunja.tests` to your review and it'll include building/running the nixos tests.

I built manually:

```
adam@nixos nixpkgs on HEAD (f9b564c) took 4s
𑁱 nix build -f . vikunja.tests --print-out-paths
/nix/store/m6fki3b8r5v7pdqa96b09jh9kfv623v0-vm-test-run-vikunja
```

I'd lean towards backporting all the upgrades to 25.11 given the security vulnerabilities, but @leona-ya is the maintainer who will need to make that call.
