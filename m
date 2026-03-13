From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.datamodel-code-generator: disable failing test
Date: Fri, 13 Mar 2026 21:46:21 +0000
Message-ID: <499597.c4058165175@nixpkgs.nixlore.dev>
In-Reply-To: <499597@nixpkgs.nixlore.dev>
References: <499597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499597#issuecomment-4058165175
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: inline-snapshot has ostensibly fixed this issue upstream in [v0.32.5](https://github.com/15r10nk/inline-snapshot/releases/tag/0.32.5), but I don't know if dealing with those extra 2,000-ish rebuilds (in comparison to just merging this PR) is desirable.

Edit: I can confirm the inline-snapshot update fixes the build.
Edit: The rebuilds would also be Linux-only, as inline-snapshot is currently failing via qpdf on Darwin (e.g. https://hydra.nixos.org/build/324039058).
