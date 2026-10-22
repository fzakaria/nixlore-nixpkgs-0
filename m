From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] factor-lang: 0.101 -> 0.102; Switch to pcre2; mark old versions for removal
Date: Thu, 22 Oct 2026 11:21:57 +0000
Message-ID: <573955.c6339511514@nixpkgs.nixlore.dev>
In-Reply-To: <573955@nixpkgs.nixlore.dev>
References: <573955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573955#issuecomment-6339511514
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is correct! @mrjbq7 could you, maybe, come up with a small factor application that triggers the generation of **all** possible staging images. What I do right now (see `staging.nix`) is that I make a deployment configuration for the `compiler` vocab and one for the `hello-world` vocab, which triggers building quite a few staging image configurations. I suspect, though, it does not trigger building all of them.
