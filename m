From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devin-desktop: mark as broken due to downloads being unavailable
Date: Tue, 24 Nov 2026 21:52:28 +0000
Message-ID: <592672.c7145502975@nixpkgs.nixlore.dev>
In-Reply-To: <592672@nixpkgs.nixlore.dev>
References: <592672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592672#issuecomment-7145502975
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> hiya, we yanked a bunch of old versions, but current builds should still be available! try 3.14.30833
> 
> shall we update the package instead?

The last PR, only a few days ago, is now broken. "Yanking" a week old package is unacceptable if the derivation is broken before landing on `nixpkgs-unstable`. (v3.14.30819, released November 17, 2026).

We cannot build this in Hydra (our CI) and ship a binary due to the package's unfree license. So users depend on the specified download being available at the time of installation.

There's an open support ticket. If you can give me an actual version lifetime and assurances that these unpredictable bulk deletions are not going to keep happening, then I can revert this change and ensure this is in our stable release.
