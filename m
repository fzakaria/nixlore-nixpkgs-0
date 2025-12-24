From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.telescope-hierarchy-nvim: init at 2025-12-19
Date: Wed, 24 Dec 2025 05:21:01 +0000
Message-ID: <472541.c3688716356@nixpkgs.nixlore.dev>
In-Reply-To: <472541@nixpkgs.nixlore.dev>
References: <472541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472541#issuecomment-3688716356
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's exactly what I did, as far as I can tell? I did it again exactly as you said and pushed, not sure if there's a difference.

It's no longer attempting to revert a bunch of `name` and `hash` changes, so it looks good. Just needs the `overrides` to fix `checkPhase` failures.
