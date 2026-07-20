From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: noto-fonts: Missing static formats
Date: Mon, 20 Jul 2026 21:48:48 +0000
Message-ID: <542796.c5027617651@nixpkgs.nixlore.dev>
In-Reply-To: <542796@nixpkgs.nixlore.dev>
References: <542796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542796#issuecomment-5027617651
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mathnerd314 I don't want to take over maintance of the package.

To me this is squarely a *bug*, as the package is not working correctly, as any normal person would I expected it to. Not all software supports variable tech, I shouldn't have to learn about font tech to know what packages to pick.

No consideration for compatibility was made.

> Google was just using freetype's autohinting and you could achieve almost exactly the same rendering by messing with fontconfig a little.

From my understanding ttfautohint uses the same algorithm, but ttfautohint has facilities to handhold the system, the tool doesn't exist purely for Windows, but to improve artistic control of the hinting systems. Things you cannot do with fontconfig files.

And even if fontconfig allowed such power, You'd also be assuming that software is using linux-only tooling like fontconfig, and is bug free, stuff like video games use SDL, which does not use fontconfig.

Personally I think if the package maintainer wants to chase "Small packages" by only picking the most newist font tech, they should make it squarely an opt-in option, and provide proper standard interface for this sort of thing with nixpkgs.

I wasted many hours wondering why my fonts looked like crap in Cantata, It was no easy to find, the fact this was caused by a packaging decision 2 years ago that didn't ever consider compatibility issues, and still dismissing my report without considering such issues is annoying and frustrating.
