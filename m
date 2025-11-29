From: "kuruczgy" <kuruczgy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: 144.0 crashes on page load in `nsPNGEncoder::ConvertHostARGBRow` when favicons are enabled when official Homebrew builds unaffected on macOS 26 aarch64-darwin
Date: Sat, 29 Nov 2025 17:24:05 +0000
Message-ID: <453372.c3591819131@nixpkgs.nixlore.dev>
In-Reply-To: <453372@nixpkgs.nixlore.dev>
References: <453372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453372#issuecomment-3591819131
X-GitHub-Login: kuruczgy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am seeing crashes on aarch64-linux, it's a different signature, but since this seems to be a compiler bug, could it be related? https://crash-stats.mozilla.org/report/index/fd99f57d-0ffa-4aac-aec0-ff5050251129

I cannot test #462094 since it seems the 32GB RAM of my laptop is not enough to compile firefox :/

EDIT: note that this is with `browser.chrome.site_icons = false`
