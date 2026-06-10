From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libpng: Chunk smuggling in push-mode APNG parser via unconsumed chunk body
Date: Wed, 10 Jun 2026 20:05:15 +0000
Message-ID: <528286.c4673985876@nixpkgs.nixlore.dev>
In-Reply-To: <528286@nixpkgs.nixlore.dev>
References: <528286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528286#issuecomment-4673985876
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Are we sure this was fixed in 1.6.58?
I'm not seeing something equivalent to https://github.com/pnggroup/libpng/commit/faf06924688b62d7c1654b5ceddedbde66ffadb4 in the diff between 1.6.56 and 1.6.58.
