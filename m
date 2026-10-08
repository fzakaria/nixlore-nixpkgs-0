From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: swift: linking packages with c++ interop fails with both gnu ld and lld
Date: Thu, 08 Oct 2026 13:02:12 +0000
Message-ID: <570491.c6060459194@nixpkgs.nixlore.dev>
In-Reply-To: <570491@nixpkgs.nixlore.dev>
References: <570491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570491#issuecomment-6060459194
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m switching Swift to use LLD on both Darwin and Linux to build the compiler and the stdlib. It appears to fix both of these issues. That work will land along with Swift 6.4, which I’m still targeting for 26.11.
