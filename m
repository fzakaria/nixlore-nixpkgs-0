From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.05] knot-dns: 3.5.9 -> 3.5.10
Date: Wed, 21 Oct 2026 06:53:02 +0000
Message-ID: <576707.c6309978372@nixpkgs.nixlore.dev>
In-Reply-To: <576707@nixpkgs.nixlore.dev>
References: <576707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576707#issuecomment-6309978372
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Security: CPU-expensive parsing of crafted DNS messages. That affects Knot Resolver more than Knot DNS itself (they share the parser).
