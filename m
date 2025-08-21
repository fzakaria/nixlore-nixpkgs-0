From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] added GCC as an objective c compiler, added gnustep-packages that use gcc
Date: Thu, 21 Aug 2025 11:57:59 +0000
Message-ID: <435551.r3140329586@nixpkgs.nixlore.dev>
In-Reply-To: <435551@nixpkgs.nixlore.dev>
References: <435551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435551#pullrequestreview-3140329586
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GNUstep upstream [specifically recommend against using GCC](https://developer.gnustep.org/Guides/Setup/Linux/index.html):

> Avoid your distribution packages – it is often outdated and sometimes is compiled using GCC, which disables ARC and modern Objective-C features.

Is there a reason we should diverge from that recommendation, given that mixing code compiled with GCC and Clang is a fully‐supported use case and should not cause any issues? We certainly don’t want to introduce new separate copy‐pasted `*-gcc` variant packages for something that can be done with a simple override, in any case.
