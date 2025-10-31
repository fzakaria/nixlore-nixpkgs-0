From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.uv-build: decouple from uv
Date: Fri, 31 Oct 2025 15:46:03 +0000
Message-ID: <457247.c3473692125@nixpkgs.nixlore.dev>
In-Reply-To: <457247@nixpkgs.nixlore.dev>
References: <457247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457247#issuecomment-3473692125
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Only 1k / 10k rebuilds come from the `home-assistant` dependency.

I would argue home-assistant rebuilds are also due to cryptography. It is basically very tightly integrated in the package set and rebuilds half of all python packages.
