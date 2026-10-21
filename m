From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knot-dns: 3.6.1 -> 3.6.2
Date: Wed, 21 Oct 2026 06:30:12 +0000
Message-ID: <576703.c6309639580@nixpkgs.nixlore.dev>
In-Reply-To: <576703@nixpkgs.nixlore.dev>
References: <576703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576703#issuecomment-6309639580
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Security: CPU-expensive parsing of crafted DNS messages.  That affects Knot Resolver more than Knot DNS itself (they share the parser).
