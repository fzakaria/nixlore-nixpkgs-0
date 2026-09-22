From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] nodejs_26: 26.9.0 -> 26.10.0
Date: Tue, 22 Sep 2026 20:49:52 +0000
Message-ID: <565796.c5783937247@nixpkgs.nixlore.dev>
In-Reply-To: <565796@nixpkgs.nixlore.dev>
References: <565796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565796#issuecomment-5783937247
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is likely due to https://github.com/NixOS/nixpkgs/pull/557405 not being backported to stable (it did cause some breakage (https://github.com/NixOS/nixpkgs/pull/560952), so not backporting is probably more prudent). I've opened https://github.com/NixOS/nixpkgs/pull/566000 to fix the build
