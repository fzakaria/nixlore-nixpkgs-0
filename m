From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nsncd: 1.5.3 -> 1.6.0
Date: Tue, 10 Nov 2026 08:49:11 +0000
Message-ID: <585890.c6763069806@nixpkgs.nixlore.dev>
In-Reply-To: <585890@nixpkgs.nixlore.dev>
References: <585890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585890#issuecomment-6763069806
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's wait branch off (November 23) before merging this one, there's no ongoing known bug this release would fix and the blast radius in case of screwup would be quite consequent.

Edit: just had a look at the dns-lookup bump, it seems pretty much no-op for us https://github.com/keeperofdakeys/dns-lookup/compare/4.0.1...4.0.2 . Overall, this nsncd release is mostly no-op as far as NixOS is concerned.
