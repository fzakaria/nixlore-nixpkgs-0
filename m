From: "redianthus" <redianthus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.findlib: drop compiler references from built closures
Date: Wed, 24 Jun 2026 12:41:59 +0000
Message-ID: <534051.c4789388971@nixpkgs.nixlore.dev>
In-Reply-To: <534051@nixpkgs.nixlore.dev>
References: <534051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534051#issuecomment-4789388971
X-GitHub-Login: redianthus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> maybe we should just use this as is, and have users set dontStripOCamlReferences (can be overridden globally if they have a overlay on findlib) if they need the paths for jumping to definition

I'm afraid this is potentially breaking more than just the LSP. Have you tried `utop` autocompletion? Or `ocp-browser`? What about merlin ?

EDIT: I agree with @Alizter, I'd prefer if the stripping was opt-in and disabled by default for these reasons.
