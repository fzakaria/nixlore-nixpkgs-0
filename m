From: "rcambrj" <rcambrj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing Documentation: /dev/root is not available with systemd stage 1
Date: Sun, 31 May 2026 10:39:27 +0000
Message-ID: <526285.c4586439466@nixpkgs.nixlore.dev>
In-Reply-To: <526285@nixpkgs.nixlore.dev>
References: <526285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526285#issuecomment-4586439466
X-GitHub-Login: rcambrj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should add that I made this fix when I came across it in `nixos-unstable` (two weeks ago), but because I didn't couldn't find the systemd init change in [the release notes](https://nixos.org/manual/nixpkgs/unstable/release-notes#sec-nixpkgs-release-26.05), I didn't report it - I thought it was going into 26.11. When I saw that systemd init is included in 26.05 in [yesterday's blog post](https://nixos.org/blog/announcements/2026/nixos-2605/), I thought it best to report this :)

So perhaps the release notes also need amending to include the systemd init change!
