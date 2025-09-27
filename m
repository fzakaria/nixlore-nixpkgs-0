From: "phiadaarr" <phiadaarr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nanobind: 2.8.0 -> 2.9.2
Date: Sat, 27 Sep 2025 07:33:56 +0000
Message-ID: <446279.c3341346721@nixpkgs.nixlore.dev>
In-Reply-To: <446279@nixpkgs.nixlore.dev>
References: <446279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446279#issuecomment-3341346721
X-GitHub-Login: phiadaarr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, can confirm this. I went through all 42 failed packages and ran `nix-build -A <packagename>` on 724b779c092df120ee49c18a7bf0d2cf38fb4f51 on them. They all failed.

So I believe my patch does not introduce additional failures.
