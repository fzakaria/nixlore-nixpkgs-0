From: "Bad3r" <Bad3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brave-origin: init at 1.91.157
Date: Thu, 23 Apr 2026 17:23:26 +0000
Message-ID: <511131.c4306410681@nixpkgs.nixlore.dev>
In-Reply-To: <511131@nixpkgs.nixlore.dev>
References: <511131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511131#issuecomment-4306410681
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @uskudnik, @rht, @JeffLabonte, @nasirhm, @buckley310,
as the maintainers of the existing `brave` package, your input on this PR would be very welcome.

Brave Origin is a new, "separate" browser from Brave (https://support.brave.app/hc/en-us/articles/38561489788173-What-is-Brave-Origin). It is currently published through the `-nightly` pre-release track.

> What is Brave Origin?
>
> Brave Origin is a paid* version of the browser for users who don’t need all the features that support Brave as a business, but still want the privacy that only Brave offers. Origin users will continue to benefit from our industry-leading privacy, adblock, and speed (via Shields), as well as regular software updates, Chromium patches, and security and privacy improvements. Origin will remove** most other features from the browser.
>
> \* Origin is available as a free download for Linux desktop users.
>
> ** If you opt to use Origin as an upgrade to the existing version of Brave on your device, you’ll unlock a new Settings panel where you can toggle features on / off as you wish.

The derivation here closely mirrors `pkgs/by-name/br/brave/`, so it might be better to factor both brave packages into a single channel-parameterised `make-brave.nix` shared across `brave` and `brave-origin`.
