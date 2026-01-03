From: "davidkern" <davidkern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracy: 0.11.1 -> {0.11.1, 0.12.2, 0.13.1}
Date: Sat, 03 Jan 2026 05:49:41 +0000
Message-ID: <476455.c3706792328@nixpkgs.nixlore.dev>
In-Reply-To: <476455@nixpkgs.nixlore.dev>
References: <476455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476455#issuecomment-3706792328
X-GitHub-Login: davidkern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ... it'd be nice to add a `dev` output to the derivation that packages the client config for easier integration of Tracy.

I have not investigated how supercell-wx is using tracy yet, but I see from the build failure that it does a cmake fetchcontent from tracy.src. So adding additional outputs like `dev` may actually be along the path to fixing that.

I'd suggest it probably makes sense to get 0.12.2 out via #428369 since that is ready to go. This PR could then do some additional work on adding outputs along with the version split and cover any other refactors desired.

I have some time to work on this, but would need some feedback on what would be worthwhile to do.
