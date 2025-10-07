From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: intel-graphics-compiler
Date: Tue, 07 Oct 2025 23:33:03 +0000
Message-ID: <448304.c3379033761@nixpkgs.nixlore.dev>
In-Reply-To: <448304@nixpkgs.nixlore.dev>
References: <448304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448304#issuecomment-3379033761
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it seems that this has not made it to unstable yet. As I just updated my nixpkgs input and it still fails(am on nixos-unstable)

Yes it was just recently pushed. Give it some time to roll into the channel. Alternatively, just override the package in-place (or overlay) to deploy the fix in your configuration.
