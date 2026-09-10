From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport staging-26.05] bubblewrap: 0.11.2 -> 0.12.0
Date: Thu, 10 Sep 2026 10:28:42 +0000
Message-ID: <560275.c5617156200@nixpkgs.nixlore.dev>
In-Reply-To: <560275@nixpkgs.nixlore.dev>
References: <560275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560275#issuecomment-5617156200
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This version removes the support for building a setuid bubblewrap.

It's not great, but my understanding is that setuid would clash with the security fixes in this case...
