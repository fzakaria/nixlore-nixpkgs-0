From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.3.3 -> 6.4.3
Date: Sun, 10 Aug 2025 00:16:02 +0000
Message-ID: <427944.c3172254627@nixpkgs.nixlore.dev>
In-Reply-To: <427944@nixpkgs.nixlore.dev>
References: <427944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427944#issuecomment-3172254627
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aotriton segfaults in `std::__detail::_Prime_rehash_policy::_M_next_bkt` on dlopen if built with the ROCm toolchain. This doesn't matter right now, we can use the normal stdenv, but it'll be a problem in the next aotriton release because it bundles ROCm/aiter and needs the ROCm toolchain.

Haven't managed to figure out why yet.
