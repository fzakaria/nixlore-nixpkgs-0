From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ld64: static initializers run out of order in binaries with more than 128 initializers
Date: Tue, 29 Sep 2026 00:43:36 +0000
Message-ID: <567844.c5881444966@nixpkgs.nixlore.dev>
In-Reply-To: <567844@nixpkgs.nixlore.dev>
References: <567844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/567844#issuecomment-5881444966
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the problem can be worked around using LLD, I’d recommend switching the package to link with LLD. The plan is eventually to switch to LLD on Darwin anyway. I was hoping to do this for 26.11, but Swift has consumed most of my time. Maybe for 27.05.

> I built and tested two candidate fixes against cctools-port 956.6, the same source nixpkgs uses.

Nixpkgs uses Apple’s upstream sources with select patches.
