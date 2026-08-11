From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpisp: 1.2.1 -> 1.7.0
Date: Tue, 11 Aug 2026 05:28:52 +0000
Message-ID: <548298.c5249338094@nixpkgs.nixlore.dev>
In-Reply-To: <548298@nixpkgs.nixlore.dev>
References: <548298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548298#issuecomment-5249338094
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On aarch64, the libpisp -> libcamera -> pipewire rebuild tried to unpack 485 GB into a 108 GB `/nix` filesystem, so it ran out of space and reported all the downstream packages as failed. It's not a true failure, just a limitation of nixpkgs-review-gha on GitHub Actions.
