From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fractal
Date: Mon, 25 Aug 2025 00:43:54 +0000
Message-ID: <436588.c3218512830@nixpkgs.nixlore.dev>
In-Reply-To: <436588@nixpkgs.nixlore.dev>
References: <436588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436588#issuecomment-3218512830
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `libwebp` is missing, [it was added as a dependency in August 2024](https://gitlab.gnome.org/World/fractal/-/commit/d0ec5dacaf2b18a04ca5d1ad11b2bc98e9bdb979)

I was able to build the executable and run it successfully after adding it (and rebuilding everything, that took a while)

I'll open a PR for this
