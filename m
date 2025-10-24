From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: 144.0 crashes on page load in `nsPNGEncoder::ConvertHostARGBRow` when favicons are enabled when official Homebrew builds unaffected on macOS 26 aarch64-darwin
Date: Fri, 24 Oct 2025 18:58:15 +0000
Message-ID: <453372.c3444480992@nixpkgs.nixlore.dev>
In-Reply-To: <453372@nixpkgs.nixlore.dev>
References: <453372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453372#issuecomment-3444480992
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: I think if you "build" `firefox-unwrapped`, it won't need to build anything - it will pull the build from cache. So it may save you some compilation time to get to reproduction.

---

Since you mentioned the `buildid` being the same: would you suggest us to modify it (somehow?) in nixpkgs so that reports are not mixed with your official builds? Any guidance is appreciated.
