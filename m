From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mudlet: 4.17.2 -> 4.19.1
Date: Thu, 23 Oct 2025 16:27:24 +0000
Message-ID: <451846.c3437959409@nixpkgs.nixlore.dev>
In-Reply-To: <451846@nixpkgs.nixlore.dev>
References: <451846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451846#issuecomment-3437959409
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nope, this happened right by the end:
```
fatal error: 'Sparkle/Sparkle.h' file not found
```
I guess we need to disable sparkle updater?

Maybe this at cmakeFlags?
`"-DUSE_UPDATER=OFF"`
or
`WITH_UPDATER=NO`
