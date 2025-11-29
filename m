From: "IanHollow" <IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: 144.0 crashes on page load in `nsPNGEncoder::ConvertHostARGBRow` when favicons are enabled when official Homebrew builds unaffected on macOS 26 aarch64-darwin
Date: Sat, 29 Nov 2025 20:45:15 +0000
Message-ID: <453372.c3591927813@nixpkgs.nixlore.dev>
In-Reply-To: <453372@nixpkgs.nixlore.dev>
References: <453372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453372#issuecomment-3591927813
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kuruczgy Could share more about what version of Firefox you are running. I am on nixpkgs at commit 85a6c4a07faa12aaccd81b36ba9bfc2bec974fa1 which is Firefox version 145.0.1. I am also running on an aarch64-darwin system and I am not having any issues on this version. This rev number seems to be about from 2 weeks ago relative to the master branch, so if there were changes to the master branch since then that breaks Firefox then I do not know about it yet.

It seems that Firefox version 145.0.2 has released so maybe that version has issues, but I would think it is probably related to a nix build thing not a firefox version problem.

I am surprised you cannot build Firefox with 32gb of ram as I was able to build it with only 24gb about a month ago when there was issues with version 144.
