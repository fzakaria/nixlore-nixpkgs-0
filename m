From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mjpegtools: Fix build on POWER targets with AltiVec-free baseline
Date: Fri, 31 Oct 2025 20:52:07 +0000
Message-ID: <457351.c3474868638@nixpkgs.nixlore.dev>
In-Reply-To: <457351@nixpkgs.nixlore.dev>
References: <457351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457351#issuecomment-3474868638
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package was failing before this PR, even when doing cross. So this is testable even without a POWER machine:

@ofborg build pkgsCross.ppc64-elfv1.mjpegtools
