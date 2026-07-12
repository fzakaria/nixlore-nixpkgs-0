From: "miniBill" <miniBill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elmPackages.elm: 0.19.1 -> 0.19.2
Date: Sun, 12 Jul 2026 21:42:28 +0000
Message-ID: <541199.c4952883452@nixpkgs.nixlore.dev>
In-Reply-To: <541199@nixpkgs.nixlore.dev>
References: <541199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541199#issuecomment-4952883452
X-GitHub-Login: miniBill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Considering the timelines I think it's very worth keeping 0.19.1 around at least until 26.11 if not further.

While most of the ecosystem is already compatible with 0.19.2 or getting there soon* there will be projects which will stay behind for a while. I think it's also worth setting up the "multiversion" work because we will have several more before 1.0 and it would be very inconvenient to force everything to be on the same clock.

\* elm-test{,-rs} are, elm-json doesn't care, elm-format doesn't care, lamdera is going to soon - gosh, we really need to switch to packaging a from-build version of it...
