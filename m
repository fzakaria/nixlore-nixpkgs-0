From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/build: build nixpkgs tarball
Date: Wed, 23 Jul 2025 12:26:50 +0000
Message-ID: <427434.c3107794415@nixpkgs.nixlore.dev>
In-Reply-To: <427434@nixpkgs.nixlore.dev>
References: <427434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427434#issuecomment-3107794415
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> pending the blockers mentioned in the description.

The update for the pin is not needed anymore, because we don't need to use Nix 2.30 for it. Lix is equally fast, it's only Nix 2.28 and 2.29 that are slow (I did not test 2.24).

Thus, I don't consider there to be any blockers right now.
