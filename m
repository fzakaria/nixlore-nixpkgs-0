From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: doc: update references to `nixfmt-rfc-style` to simply `nixfmt`
Date: Wed, 28 Jan 2026 21:29:17 +0000
Message-ID: <425583.c3814029136@nixpkgs.nixlore.dev>
In-Reply-To: <425583@nixpkgs.nixlore.dev>
References: <425583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425583#issuecomment-3814029136
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `pkgs.nixfmt-rfc-style` alias will begin warning about its deprecation once 25.11 is marked as the "oldest supported version", i.e. after 26.05's release and 25.05 being marked "unmaintained".

This happened a couple months ago.

> Personally, I'd propose the docs be updated _before_ the warning comes into force

Too late, the warning is now active on unstable. We should now aim to have the docs updated well before 26.05 is released.

We've had a couple PRs to update specific things (devcontainer and the nixfmt README), but still need to update docs in Nixpkgs.
