From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ifcopenshell,python3Packages.ifcopenshell: 0.8.3 -> 0.9.0 and split package in 2
Date: Thu, 26 Nov 2026 08:22:19 +0000
Message-ID: <531034.c7186513167@nixpkgs.nixlore.dev>
In-Reply-To: <531034@nixpkgs.nixlore.dev>
References: <531034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531034#issuecomment-7186513167
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@imincik done! Ive also addressed your comment on matrix (replacing ".so" by `stdenv.hostPlatform.extensions.sharedLibrary` and I removed the "HDF5_*" cmake variables, not used upstream any more apparently.

I'm currently running `nixpkgs-review`.
