From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-25.11] python3Packages.pyopenssl: backport 26.0 security fixes
Date: Tue, 05 May 2026 14:38:47 +0000
Message-ID: <510573.c4380324526@nixpkgs.nixlore.dev>
In-Reply-To: <510573@nixpkgs.nixlore.dev>
References: <510573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510573#issuecomment-4380324526
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ceph` uses version 23.1.1 where these patches don't apply.  I avoided them in 1100ff65ad783a94de661f77d3d1bee92402a657  but who knows about the security implications.

/cc ceph.meta.maintainers: @adevress @alexanderkjeldaas @johanot @krav @nh2 @benaryorg and the staging-next-25.11 PR #507470
