From: "steven-michaud" <steven-michaud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: 144.0 crashes on page load in `nsPNGEncoder::ConvertHostARGBRow` when favicons are enabled when official Homebrew builds unaffected on macOS 26 aarch64-darwin
Date: Fri, 24 Oct 2025 23:25:54 +0000
Message-ID: <453372.c3445214731@nixpkgs.nixlore.dev>
In-Reply-To: <453372@nixpkgs.nixlore.dev>
References: <453372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453372#issuecomment-3445214731
X-GitHub-Login: steven-michaud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a list of all Nix package build crashes on FF 144. Some of them are quite weird. I can't detect Nix packages directly, so I make a few twists and turns to do it indirectly. I remember your comment above about a compiler error. But I also wonder if this might be some kind of timing problem.

https://crash-stats.mozilla.org/search/?release_channel=default&proto_signature=%21~XUL&moz_crash_reason=%21~about%3Acrashparent&version=144.0&platform=Mac%20OS%20X&date=%3E%3D2025-07-24T23%3A23%3A00.000Z&date=%3C2025-10-24T23%3A23%3A00.000Z&_facets=signature&_facets=proto_signature&_facets=platform_version&_facets=cpu_arch&_facets=version&_sort=-date&_columns=date&_columns=signature&_columns=product&_columns=version&_columns=build_id&_columns=platform_version#facet-signature

It's really too bad these crashes don't happen on Intel Macs. Otherwise I could use my [HookCase](https://github.com/steven-michaud/HookCase) to get at them.
