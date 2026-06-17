From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk11{, -headless}: fix UB in markOop
Date: Wed, 17 Jun 2026 23:29:46 +0000
Message-ID: <532394.c4736418634@nixpkgs.nixlore.dev>
In-Reply-To: <532394@nixpkgs.nixlore.dev>
References: <532394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532394#issuecomment-4736418634
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > mathematica
> > mathematica-cuda
> > mathematica-webdoc
> > mathematica-webdoc-cuda
> 
> Require files from the commercial Mathematica CDROM distribution

I think those files are actually available for download freely, it's just that the links aren't quite stable:
- cc #450869

But yeah, makes sense why those failed to build.

___

What is the current policy for such giant patches? Fetching or vendoring?
- argument against vendoring: #327064
- argument for vendoring: #476406

So on one hand it is quite large (278'233 bytes uncompressed, 56'408 bytes after `gzip -9`), but on the other hand it's from a closed PR, which does not seems to be a stable enough source for fetching.
