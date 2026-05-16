From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tclPackages.mkTclDerivation: enable stubs by default
Date: Sat, 16 May 2026 17:26:02 +0000
Message-ID: <497492.c4467603617@nixpkgs.nixlore.dev>
In-Reply-To: <497492@nixpkgs.nixlore.dev>
References: <497492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497492#issuecomment-4467603617
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My reasoning was that most configure scripts (autotools and TEA in particular) ignore unknown arguments, and in the other case one can set `addTclConfigureFlags = false` (since by default other arguments are added as well)
