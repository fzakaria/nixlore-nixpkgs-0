From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] macvim: 181 -> 182
Date: Mon, 27 Oct 2025 20:01:21 +0000
Message-ID: <455760.c3453080389@nixpkgs.nixlore.dev>
In-Reply-To: <455760@nixpkgs.nixlore.dev>
References: <455760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455760#issuecomment-3453080389
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't remember why we need `-DMACOS_X_DARWIN`, I can experiment with removing it but I know there was a reason at some point. I also don't know why the patchfile removes the `#include "auto/osdef.h"` (especially since it looks like it's going to skip that on macOS anyway), I think that bit predates my involvement with this derivation.
