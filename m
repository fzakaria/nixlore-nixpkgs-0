From: "mara004" <mara004@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.pypdfium2: 4.30.1 -> 5.0.0
Date: Wed, 25 Feb 2026 00:55:49 +0000
Message-ID: <436330.c3955685773@nixpkgs.nixlore.dev>
In-Reply-To: <436330@nixpkgs.nixlore.dev>
References: <436330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436330#issuecomment-3955685773
X-GitHub-Login: mara004
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quoting from another thread we've had back then:

*mara004 writes*
> [.] you might want to look into building pdfium from source, as distributions don't usually repack someone else's binaries. For Linux-ish systems, we now have a build script that should be portable across different architectures, to help with that process:
https://github.com/pypdfium2-team/pypdfium2/blob/main/setupsrc/build_native.py [updated link]
> 
> See also https://github.com/pypdfium2-team/pypdfium2/tree/main?tab=readme-ov-file#with-self-built-pdfium

*booxter writes*
> I don't know the full backstory of why we package -binaries and not build from source, but I suspect it stems from chromium build environment being hard to deal with. Not sure there's capacity to fix it at the moment.
