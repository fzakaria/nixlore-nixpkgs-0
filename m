From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.clip: 1.0-unstable-2022-07-27 -> 1.0-unstable-2026-03-25
Date: Sun, 15 Nov 2026 10:59:28 +0000
Message-ID: <588152.rc4578089965@nixpkgs.nixlore.dev>
In-Reply-To: <588152.rc4578027292@nixpkgs.nixlore.dev>
References: <588152@nixpkgs.nixlore.dev> <588152.rc4578027292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588152#discussion_r4578089965
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/clip/default.nix b/pkgs/development/python-modules/clip/default.nix

9f24d55246ce5675645e200778b0b208a8889ea0 didn't just change the scheme, it also changed the date in the version to the actual author date and commit date of https://github.com/openai/CLIP/commit/d50d76daa670286dd6cacf3bcd80b5e4823fc8e1.

> Would that make more sense?

I don't know. Are there upstream changes worth picking up and/or a tagged release we can use? Then bumping would make sense, otherwise adding `standard-pkg-resources` to fix the build suffices.
