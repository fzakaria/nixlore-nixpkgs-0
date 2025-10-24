From: "steven-michaud" <steven-michaud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: 144.0 crashes on page load in `nsPNGEncoder::ConvertHostARGBRow` when favicons are enabled when official Homebrew builds unaffected on macOS 26 aarch64-darwin
Date: Fri, 24 Oct 2025 22:50:15 +0000
Message-ID: <453372.c3445155858@nixpkgs.nixlore.dev>
In-Reply-To: <453372@nixpkgs.nixlore.dev>
References: <453372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453372#issuecomment-3445155858
X-GitHub-Login: steven-michaud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As best I can tell, you can't create a `/nix` directory "by hand" on any macOS box. That's what stopped me from trying to do a single-user install, which would have been *much* easier to uninstall.

Thanks for the `lldb` info! It worked like a charm. Odd that it doesn't work with Mozilla builds. And the Nix package build has all the symbols! (They're wiped in Mozilla Firefox release builds.)
