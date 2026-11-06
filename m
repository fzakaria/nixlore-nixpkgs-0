From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpv-unwrapped: 0.41.0 -> 0.42.0
Date: Fri, 06 Nov 2026 03:14:37 +0000
Message-ID: <583691.c6675873982@nixpkgs.nixlore.dev>
In-Reply-To: <583691@nixpkgs.nixlore.dev>
References: <583691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583691#issuecomment-6675873982
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked the diff of the `meson.build`, relevant dependency changes seem to be:
* curl for HTTP
* subrandr for SRv3 subtitles
* dvdread for DVD Audio (the Super Audio CD competitor, not audio on DVD Video discs)

curl should be easy to add. dvdread needs and update and subrandr are not packaged, but I don't believe any are critical for the update, they can be added in another PR later.
