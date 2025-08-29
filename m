From: "robsliwi" <robsliwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ansible-core: 2.18.7 -> 2.19.1
Date: Fri, 29 Aug 2025 08:27:10 +0000
Message-ID: <435368.c3236189152@nixpkgs.nixlore.dev>
In-Reply-To: <435368@nixpkgs.nixlore.dev>
References: <435368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435368#issuecomment-3236189152
X-GitHub-Login: robsliwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for having a look! Just bumped ansible-core a patch level up as they have released one in the meantime.
Just by looking at the build failure of `ansible-runner` (and `ansible-navigator` and `ansible-kernel`), all three point to the same two failures in the tests of `ansible-runner`: `fake_playbook.yml` that cannot be found on the filesystem and an assertion that breaks.
~I'd suggest handling those in another PR/issue as hydra is green for both.~
Created an issue for the build failure of `ansible-runner`: https://github.com/NixOS/nixpkgs/issues/438172
