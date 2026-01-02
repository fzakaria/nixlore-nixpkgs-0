From: "starius" <starius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin: 30.0 -> 30.1
Date: Fri, 02 Jan 2026 23:29:35 +0000
Message-ID: <476387.c3706470778@nixpkgs.nixlore.dev>
In-Reply-To: <476387@nixpkgs.nixlore.dev>
References: <476387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476387#issuecomment-3706470778
X-GitHub-Login: starius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roconnor I collected the list of signers who signed all of 3 recent releases, so they are unlikely to change. If they change for a good reason, we can update the list.

There is a long list of signers in this PR for example: https://github.com/bitcoin-core/guix.sigs/pull/2107 open "Details" in the description.
So I think it is also not a bad idea to have a long list in Nix as well?

They are not random folks, but developers of Bitcoin Core and their keys come from https://github.com/bitcoin-core/guix.sigs/tree/main/builder-keys so I think it still makes sense to check their signatures. At least if many of them do not sign a release, this would deserve attention of Nix maintainers.
