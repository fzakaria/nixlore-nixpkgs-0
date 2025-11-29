From: "kuruczgy" <kuruczgy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: 144.0 crashes on page load in `nsPNGEncoder::ConvertHostARGBRow` when favicons are enabled when official Homebrew builds unaffected on macOS 26 aarch64-darwin
Date: Sat, 29 Nov 2025 22:28:33 +0000
Message-ID: <453372.c3591990144@nixpkgs.nixlore.dev>
In-Reply-To: <453372@nixpkgs.nixlore.dev>
References: <453372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453372#issuecomment-3591990144
X-GitHub-Login: kuruczgy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@IanHollow I just updated to d57a5f702e3ec4b05cade4db9448ec6f5f31c5b4 today, and I saw the crash on that too. It's version 145.0.2, you can see it also in the crash report I linked.

> I am also running on an aarch64-darwin system

Just to clarify, I am on `aarch64-linux`, not `aarch64-darwin`.
