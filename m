From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchurl: enable strictDeps, rework mirrorsFile
Date: Wed, 09 Sep 2026 19:47:07 +0000
Message-ID: <552662.c5607762422@nixpkgs.nixlore.dev>
In-Reply-To: <552662@nixpkgs.nixlore.dev>
References: <552662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552662#issuecomment-5607762422
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> __structuredAttrs= true and strictDeps being always set.\n\nNote: __structuredAttrs was already set in fetchurl, we only add strictDeps (the original version of the PR added __structuredAttrs to the mirrorFile but that is now completely sidestepped by toFile).\nI'll make a release note for the strictDeps, but since the function only accepted nativeBuildInputs directly (i.e. not via derivationArgs) I don't expect problems there.

Ouch! I totally forgot the `__structuredAttrs` was already there.
There's no backward incompatibility then.
