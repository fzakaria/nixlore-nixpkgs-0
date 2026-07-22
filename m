From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bolt-launcher: remove openssl_1_1, mark as broken with RS3
Date: Wed, 22 Jul 2026 18:50:16 +0000
Message-ID: <531289.c5050142350@nixpkgs.nixlore.dev>
In-Reply-To: <531289@nixpkgs.nixlore.dev>
References: <531289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531289#issuecomment-5050142350
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't play RS3 (only OSRS) so I can't speak to which workaround is best for RS3 users, but this seems like the right way to go in the meantime. We might want to add a note (in a separate PR?) to the error message guiding users on how to run the package once this is merged. @JasperSurmont might be better suited to suggest the exact wording for that, or we could document the details in the wiki and reference it in the error message.

Either way, I don't think `bolt-launcher` should be a blocker for the OpenSSL 1.1 removal.

- #269713

Edit: Created a wiki page ([Bolt-launcher](https://wiki.nixos.org/wiki/Bolt-launcher)). I will update the error message to point to it in my next update PR unless someone else handles it first.
