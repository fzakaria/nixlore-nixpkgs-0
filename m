From: "steven-michaud" <steven-michaud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: 144.0 crashes on page load in `nsPNGEncoder::ConvertHostARGBRow` when favicons are enabled when official Homebrew builds unaffected on macOS 26 aarch64-darwin
Date: Fri, 24 Oct 2025 18:34:52 +0000
Message-ID: <453372.c3444408350@nixpkgs.nixlore.dev>
In-Reply-To: <453372@nixpkgs.nixlore.dev>
References: <453372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453372#issuecomment-3444408350
X-GitHub-Login: steven-michaud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I successfully built `firefox-wrapped`, and confirmed that it has the same `buildid` that the Mozilla releases of FF 144 do.

I also discovered that I need a "fine-grained access token" for use with `gh` (previously I only had a "classic" one, which doesn't work). I can't fathom why `gh` needs an access token for read-only access, but at least I've now got it working.

In an hour or two I should be able to build `firefox`.

Then the fun truly starts -- trying to reproduce these crashes.
