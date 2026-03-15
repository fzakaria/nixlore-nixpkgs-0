From: "ameertaweel" <ameertaweel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_miniflux:_2.2.17_=E2=86=92_2.2.18?=
Date: Sun, 15 Mar 2026 12:22:55 +0000
Message-ID: <500034.c4062887149@nixpkgs.nixlore.dev>
In-Reply-To: <500034@nixpkgs.nixlore.dev>
References: <500034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500034#issuecomment-4062887149
X-GitHub-Login: ameertaweel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we mention something about the breaking changes in this Miniflux release in Nixpkgs release notes?
https://miniflux.app/releases/2.2.18.html#breaking-changes

> ### Breaking Changes
> 
> To prevent potential SSRF, Miniflux now blocks access to services hosted on private networks by default.
> 
> - `FETCHER_ALLOW_PRIVATE_NETWORKS=1` must now be enabled to access feeds hosted on a local network.
> - `INTEGRATION_ALLOW_PRIVATE_NETWORKS=1` must now be enabled to access third-party integration services hosted on a local network.
