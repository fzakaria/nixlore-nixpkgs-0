From: "steven-michaud" <steven-michaud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: 144.0 crashes on page load in `nsPNGEncoder::ConvertHostARGBRow` when favicons are enabled when official Homebrew builds unaffected on macOS 26 aarch64-darwin
Date: Fri, 24 Oct 2025 19:52:22 +0000
Message-ID: <453372.c3444696707@nixpkgs.nixlore.dev>
In-Reply-To: <453372@nixpkgs.nixlore.dev>
References: <453372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453372#issuecomment-3444696707
X-GitHub-Login: steven-michaud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't worry about the Firefox `buildid`. I'm used to thinking that it's determined by when a build was made. And that's true for trunk builds, including local ones. But now it seems that it may be set to a predetermined value for release builds, and perhaps also for beta builds. The reason I focused on it was that I didn't (and still don't) really know how Nix packages are "built". I thought it might be an important clue that the `buildid` for Nix packages is the same as for the corresponding Firefox release.

As for crashes from Nix packaged Firefox builds getting mixed in with those from "regular" builds, I don't think it's a big deal. There will almost always be some quirk in the third-party crash reports that allows Mozilla to distinguish them, as is the case here.

I don't speak for Mozilla, and am not even an employee (though I was until I retired about 10 years ago). But I think it's actually a very good thing that we (and I) see crash reports from third-party distros. It helps us keep an eye on things. It should also be very useful to you: Mozilla does have an open (and very sophisticated) way to query crash reports, at https://crash-stats.mozilla.org/.
