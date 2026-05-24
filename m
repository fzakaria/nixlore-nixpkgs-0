From: "nacno-toporiame" <nacno-toporiame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: added a method to exclude packages from TeX Live collections
Date: Sun, 24 May 2026 21:22:40 +0000
Message-ID: <523729.c4529996335@nixpkgs.nixlore.dev>
In-Reply-To: <523729@nixpkgs.nixlore.dev>
References: <523729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523729#issuecomment-4529996335
X-GitHub-Login: nacno-toporiame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps it's worth noting that overlays modifying `pkgs.texlivePackages` don't produce the expected effect, as `buildTeXEnv` doesn't at all refer to the package set.
