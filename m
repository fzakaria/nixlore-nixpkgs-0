From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [release-25.11] nix: apply patches for GHSA-g3g9-5vj6-r3gj
Date: Tue, 07 Apr 2026 19:11:43 +0000
Message-ID: <507681.c4201561652@nixpkgs.nixlore.dev>
In-Reply-To: <507681@nixpkgs.nixlore.dev>
References: <507681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507681#issuecomment-4201561652
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has been fixed in backported versions in https://github.com/NixOS/nix/pull/15572. Occurs when running the test suite on kernel >= 6.19
