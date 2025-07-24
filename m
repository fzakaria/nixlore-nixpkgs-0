From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solidtime-desktop: init at 0.0.42
Date: Thu, 24 Jul 2025 09:01:20 +0000
Message-ID: <426985.r3050759471@nixpkgs.nixlore.dev>
In-Reply-To: <426985@nixpkgs.nixlore.dev>
References: <426985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426985#pullrequestreview-3050759471
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd suggest using the `finalAttrs` pattern instead of `rec`. See [buildNpmPackage nixpkgs manual section](https://nixos.org/manual/nixpkgs/stable/#javascript-buildNpmPackage). This allows easier [overriding](https://nixos.org/manual/nixpkgs/stable/#mkderivation-recursive-attributes).
