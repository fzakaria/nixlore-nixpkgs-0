From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libxfs: 6.17.0 -> 6.19.0
Date: Mon, 02 Feb 2026 19:11:42 +0000
Message-ID: <477303.c3837117341@nixpkgs.nixlore.dev>
In-Reply-To: <477303@nixpkgs.nixlore.dev>
References: <477303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477303#issuecomment-3837117341
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream says these features are only deemed stable with linux 6.18, so I'd say we should only merge this after https://github.com/NixOS/nixpkgs/pull/485549.

A relevant release notes entry could look something like this:
> xfsprogs was updated to version 6.18, which enables parent pointers and exchange-range by default. Upstream recommends not to use these features with kernels older than 6.18.
