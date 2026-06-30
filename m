From: "LovesTha" <LovesTha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Multiple packages are pinned to a vulnerable version of pnpm
Date: Tue, 30 Jun 2026 23:31:17 +0000
Message-ID: <536623.c4848768883@nixpkgs.nixlore.dev>
In-Reply-To: <536623@nixpkgs.nixlore.dev>
References: <536623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536623#issuecomment-4848768883
X-GitHub-Login: LovesTha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In the meantime, allowing `pnpm_10_29_2` is fine from a technical perspective(at least from mine), and you won't need it eventually.

If only it was that simple. I get a host of pnpm errors about lockfiles having no integrity field so it fails when building `session-desktop`

And I don't understand where to insert the pnpm override snippets, so I'm going the option to just pin the vikunja packages to old nix pkgs. I don't expose it publicly anyway.
