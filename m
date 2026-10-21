From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: vendored CA PEM bundles
Date: Wed, 21 Oct 2026 11:39:54 +0000
Message-ID: <576541.c6315000879@nixpkgs.nixlore.dev>
In-Reply-To: <576541@nixpkgs.nixlore.dev>
References: <576541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576541#issuecomment-6315000879
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if we'd want to run this in CI once we're done to prohibit further occurrences when people add more packages.

I think so. Either by adding the scanner as a postInstall hook. Or by making the scan a regular campaign.
