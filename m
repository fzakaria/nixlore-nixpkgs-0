From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] immich: 1.140.1 -> 1.142.0
Date: Tue, 23 Sep 2025 11:55:49 +0000
Message-ID: <442486.c3323690530@nixpkgs.nixlore.dev>
In-Reply-To: <442486@nixpkgs.nixlore.dev>
References: <442486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442486#issuecomment-3323690530
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another solution could be to override the vips version in the immich derivation directly and leave the vips package at 8.16.1.

Let's do this. We should introduce a new package `vips_8_17` on 25.05.
