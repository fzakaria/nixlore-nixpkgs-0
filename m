From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.NetSSLeay: patch for split OpenSSL outputs
Date: Thu, 11 Sep 2025 21:00:31 +0000
Message-ID: <442074.c3282618825@nixpkgs.nixlore.dev>
In-Reply-To: <442074@nixpkgs.nixlore.dev>
References: <442074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442074#issuecomment-3282618825
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Er, or rather I would expect a difference from a dropped `/build` if this problem existed on Linux. So I suppose `ExtUtils::MakeMaker` is indeed handling things differently there. Possibly there could be fixes to be made there (we tend to avoid run paths on Darwin anyway), but I lack the Perl expertise to dig into that right now. If this isn't s common pattern for our Perl packages then hopefully the patch is an acceptable solution to this very suboptimal upstream build system :)
