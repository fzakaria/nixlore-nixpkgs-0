From: "ReubenJ" <ReubenJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: julia: GMP_jll fails to load on aarch64-darwin, fails to find libgmp
Date: Sat, 12 Sep 2026 08:44:26 +0000
Message-ID: <557722.c5644816505@nixpkgs.nixlore.dev>
In-Reply-To: <557722@nixpkgs.nixlore.dev>
References: <557722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/557722#issuecomment-5644816505
X-GitHub-Login: ReubenJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Haven't had a chance to properly test this, but could [`fixDarwinDylibNames`](https://ryantm.github.io/nixpkgs/stdenv/platform-notes/#sec-darwin-troubleshooting-install-name-fixDarwinDylibNames) be useful to address the issue?
