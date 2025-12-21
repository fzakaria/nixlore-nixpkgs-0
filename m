From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support of Cyber Resilience Act
Date: Sun, 21 Dec 2025 12:56:54 +0000
Message-ID: <472828.c3678772673@nixpkgs.nixlore.dev>
In-Reply-To: <472828@nixpkgs.nixlore.dev>
References: <472828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472828#issuecomment-3678772673
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also we could implement something like `pkgsSbom.<package>` to provide SBOM of the packages. I've been wanting to ask this, because as we @NixOS/nim have a `buildNimSbom` function. We want to migrate off it at some point and not rely on a seperate builder which we have to maintain. So my proposal I think I want to mention is to create a pkgsCross alternative for SBOMS.

I think I would create an RFC issue first to discuss and improve on it before going ahead and implementing it.
