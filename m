From: "BrockoliniMorgan" <BrockoliniMorgan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alacritty: add x11Support and waylandSupport flags
Date: Wed, 28 Oct 2026 05:27:27 +0000
Message-ID: <578365.c6461430667@nixpkgs.nixlore.dev>
In-Reply-To: <578365@nixpkgs.nixlore.dev>
References: <578365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578365#issuecomment-6461430667
X-GitHub-Login: BrockoliniMorgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review. The reason I added this was because it's a small build, and on some machines, that 10-20MB is a lot. For example, I have a couple laptops with only 32GB of storage and this will be the only reason the closure depends on x11.

Also, this has been done with a few other packages with much less effect - [ly](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ly/ly/package.nix) for example.
