From: "marijanp" <marijanp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.findlib: drop compiler references from built closures
Date: Mon, 22 Jun 2026 18:33:58 +0000
Message-ID: <534051.c4771611372@nixpkgs.nixlore.dev>
In-Reply-To: <534051@nixpkgs.nixlore.dev>
References: <534051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534051#issuecomment-4771611372
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since `.cmt` / `.cmti` files are primarily development metadata, a reference to the compiler is not inherently problematic. In a dev-shell the compiler is normally present anyways.

The problem I am trying to avoid is runtime consumers retaining the compiler only because development metadata is installed in the same output. That is why I prefer preserving `.cmt` / `.cmti` exactly, but moving them to a `dev` output.

> we need more maintainers to chime in on this

I agree
