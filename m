From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Reinstate boot counting
Date: Fri, 05 Jun 2026 15:05:29 +0000
Message-ID: <447173.c4632922745@nixpkgs.nixlore.dev>
In-Reply-To: <447173@nixpkgs.nixlore.dev>
References: <447173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447173#issuecomment-4632922745
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found another small issue while reworking the tests: https://github.com/NixOS/nixpkgs/pull/528461

This wasn't introduced in this PR, but switching to use `switch-to-configuration` instead of `bootctl` in the tests exposed it.
Unlikely that anyone would hit this in real life, but probably better to be defensive.

PR for the tests themselves almost ready.
