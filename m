From: "kuruczgy" <kuruczgy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: 144.0 crashes on page load in `nsPNGEncoder::ConvertHostARGBRow` when favicons are enabled when official Homebrew builds unaffected on macOS 26 aarch64-darwin
Date: Sat, 29 Nov 2025 20:31:03 +0000
Message-ID: <453372.c3591920648@nixpkgs.nixlore.dev>
In-Reply-To: <453372@nixpkgs.nixlore.dev>
References: <453372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453372#issuecomment-3591920648
X-GitHub-Login: kuruczgy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm... for me this only started relative recently (~2 weeks), and I am using `master` on this laptop. I don't have a way to trigger it reliably, but it does usually crash after ~10 minutes of use, so it's not super flaky. I could try bisecting, but that's definitely gonna take time.

Also your search shows x86 systems too, so it seems this is not aarch64 specific. (It's fine on all my x86 computers though, I use 25.05 on those.)

Anyway I should probably open a new issue for this, it's clearly a different crash from this one.
