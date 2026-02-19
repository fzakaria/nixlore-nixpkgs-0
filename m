From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nixos-install-tools.passthru.tests.nixos-install-help
Date: Thu, 19 Feb 2026 09:36:21 +0000
Message-ID: <491791.c3925915505@nixpkgs.nixlore.dev>
In-Reply-To: <491791@nixpkgs.nixlore.dev>
References: <491791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/491791#issuecomment-3925915505
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, bug is simply that this test is looking for the string "NixOS Reference Pages" in the `nixos-install` and `nixos-generate-config` man pages, and those strings no longer appear there.

At this point, I'm not sure this test does anything useful.
