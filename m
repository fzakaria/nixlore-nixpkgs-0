From: "AlexandreTunstall" <AlexandreTunstall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskell.{compiler,packages}.microhs: init at 0.15.4.0
Date: Wed, 08 Apr 2026 16:35:49 +0000
Message-ID: <460845.rc3052797310@nixpkgs.nixlore.dev>
In-Reply-To: <460845.rc3052382316@nixpkgs.nixlore.dev>
References: <460845@nixpkgs.nixlore.dev> <460845.rc3052382316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460845#discussion_r3052797310
X-GitHub-Login: AlexandreTunstall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/haskell/microcabal/patches/nixpkgs-compat.patch b/pkgs/development/tools/haskell/microcabal/patches/nixpkgs-compat.patch

Good catch. I've created https://github.com/augustss/MicroCabal/pull/34 for it, so let's see how this goes.

In the meantime, I will switch to a `fetchpatch` for the above PR's diff.
