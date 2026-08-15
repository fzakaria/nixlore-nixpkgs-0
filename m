From: "philipmw" <philipmw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xarray: enable local networking on darwin to fix tests
Date: Sat, 15 Aug 2026 21:49:29 +0000
Message-ID: <553089.c5304392000@nixpkgs.nixlore.dev>
In-Reply-To: <553089@nixpkgs.nixlore.dev>
References: <553089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553089#issuecomment-5304392000
X-GitHub-Login: philipmw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage I have an alternative PR that disables the affected tests instead of disabling the sandbox:
https://github.com/NixOS/nixpkgs/pull/553127
