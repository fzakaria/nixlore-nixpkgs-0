From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: 1.99.0 -> 1.99.1
Date: Mon, 19 Oct 2026 14:08:06 +0000
Message-ID: <574572.c6269192910@nixpkgs.nixlore.dev>
In-Reply-To: <574572@nixpkgs.nixlore.dev>
References: <574572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574572#issuecomment-6269192910
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

err, actually, hmm. i think that *might* actually allow us to remove the hackery we added in 1.98 to the bootstrap rustc? we don't use rust-lld anywhere else, so this change certainly shouldn't break anything, at least. i'll try this
