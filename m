From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: show deprecated --keep-vm-state warning to users
Date: Sun, 18 Oct 2026 20:31:27 +0000
Message-ID: <575330.r5564813661@nixpkgs.nixlore.dev>
In-Reply-To: <575330@nixpkgs.nixlore.dev>
References: <575330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575330#pullrequestreview-5564813661
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't we just remove the `DeprecationWarning` instead?

Gives us a reasonbly highlighted warning still given what it takes to get deprecation warnings from Python, this is for identifying API deprecations in one's own code rather than communicating deprecations to an end-user, so I'd argue that's semantically the wrong choice anyways.
