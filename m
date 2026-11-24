From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libressl{,_4_2,_4_3}: back-apply security patch
Date: Tue, 24 Nov 2026 14:42:31 +0000
Message-ID: <592173.c7134818302@nixpkgs.nixlore.dev>
In-Reply-To: <592173@nixpkgs.nixlore.dev>
References: <592173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592173#issuecomment-7134818302
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wanted to make the minimal change possible to get the security fix, and there wasn't an obvious need to upgrade _4_3.

That does make sense in general, but for something as subtle as LibreSSL, I would prefer to just update it and ship what is upstream, rather than us shipping a version with one version number but which has slightly different properties than what that version number means in different places.

We do sometimes apply patches for LibreSSL, but the ones I remember were mainly for things like build problems, that don’t affect the logic of the library.
