From: "tnikkel" <tnikkel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: 144.0 crashes on page load in `nsPNGEncoder::ConvertHostARGBRow` when favicons are enabled when official Homebrew builds unaffected on macOS 26 aarch64-darwin
Date: Sun, 26 Oct 2025 02:17:39 +0000
Message-ID: <453372.c3447944630@nixpkgs.nixlore.dev>
In-Reply-To: <453372@nixpkgs.nixlore.dev>
References: <453372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453372#issuecomment-3447944630
X-GitHub-Login: tnikkel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In fact Firefox is working on upgrading to clang 20 right now https://bugzilla.mozilla.org/show_bug.cgi?id=1923255 and there were some recent changes that won't be in 144 that were required to make the upgrade.
