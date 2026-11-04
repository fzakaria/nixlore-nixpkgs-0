From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LibreSSL ocspcheck through 4.4.0 Memory Exhaustion via Unbounded OCSP HTTP Response
Date: Wed, 04 Nov 2026 22:06:41 +0000
Message-ID: <580857.c6643334565@nixpkgs.nixlore.dev>
In-Reply-To: <580857@nixpkgs.nixlore.dev>
References: <580857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/580857#issuecomment-6643334565
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I can tell, upstream did not backport fixes. There is https://ftp.openbsd.org/pub/OpenBSD/LibreSSL/libressl-4.2.2-relnotes.txt and https://ftp.openbsd.org/pub/OpenBSD/LibreSSL/libressl-4.3.3-relnotes.txt which do mention

> Fix OCSP responder authorization bypass in libtls and ocspcheck(8)

But that sounds like a different issue.
