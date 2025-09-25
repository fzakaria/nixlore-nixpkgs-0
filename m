From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/config/lix: init
Date: Thu, 25 Sep 2025 01:39:37 +0000
Message-ID: <445223.c3331375241@nixpkgs.nixlore.dev>
In-Reply-To: <445223@nixpkgs.nixlore.dev>
References: <445223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445223#issuecomment-3331375241
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, good idea. I wonder if we could simply expose a function called `overlayPackages` in `lixPackageSets.$VERSION`

It _might_ infrec when accessing `lixPackageSets.<version>` since it would need to evaluate `lixPackageSets = callPackage ../tools/package-management/lix {}`. Unless we compose that function outside of the `callPackage` somehow.
