From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/upki: use v4 revocation mirror
Date: Tue, 27 Oct 2026 16:59:07 +0000
Message-ID: <579713.c6448195269@nixpkgs.nixlore.dev>
In-Reply-To: <579713@nixpkgs.nixlore.dev>
References: <579713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579713#issuecomment-6448195269
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To make sure this kind of thing doesn't happen again (ex. for a v5 format), do you think defaulting to `null` makes sense? We can just write out the url in a NixOS example option.
