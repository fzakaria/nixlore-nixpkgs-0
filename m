From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] various: move to `pkgs/by-name`
Date: Sat, 17 Jan 2026 20:39:30 +0000
Message-ID: <480855.r3674380248@nixpkgs.nixlore.dev>
In-Reply-To: <480855@nixpkgs.nixlore.dev>
References: <480855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480855#pullrequestreview-3674380248
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!
Looks pretty good, only a few questions :)

What's the rule of thumb for versioned packages? Some of them are using underscores like [`gssdp_1`](https://github.com/NixOS/nixpkgs/pull/480855/commits/861ab45210a25bd6d42c372f0e20c462e4f61cfa) and some of them don't separate it like [`gtkmm2`](https://github.com/NixOS/nixpkgs/pull/480855/commits/3d308f15a41d2e18d737eb5716c7666e7aa74d3b).

When should we keep an "alias" for a default version? For example we keep [hamlib = hamlib_3](https://github.com/NixOS/nixpkgs/pull/480855/commits/f35d695383f39475c7b29454a8aea5ea1b0243c1), but we make a warning that `gocanvas_1` should be used instead of `gocanvas` in https://github.com/NixOS/nixpkgs/pull/480855/commits/469032e3a92548141bfa22339bdc04ef97bef3ca.
