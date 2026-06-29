From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] acl: 2.3.2 -> 2.4.0
Date: Mon, 29 Jun 2026 20:11:36 +0000
Message-ID: <536757.c4836612852@nixpkgs.nixlore.dev>
In-Reply-To: <536757@nixpkgs.nixlore.dev>
References: <536757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536757#issuecomment-4836612852
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

okay, we've added a trivial patch to gnutar that *just* renames the functions as they're present on v1.35. this is the same approach as that patch from the mailing list. i don't *like* this, but it seems fairly risk-free (since these are `static` functions) and it's the best idea we have.
