From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] zellijPlugins: init
Date: Fri, 05 Jun 2026 11:04:02 +0000
Message-ID: <528039.c4630840217@nixpkgs.nixlore.dev>
In-Reply-To: <528039@nixpkgs.nixlore.dev>
References: <528039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528039#issuecomment-4630840217
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per official guideline, new packages are allowed to be backported

https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases

The only restriction is backwards compatibility. And this can only break overlays if someone overrides zellij with custom arguments. AFAIK, overlays are not a public API, otherwise almost any update to a package would be backwards incompatible.
