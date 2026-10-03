From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hatch-vcs: use finalAttrs
Date: Sat, 03 Oct 2026 13:48:25 +0000
Message-ID: <569631.r5401078475@nixpkgs.nixlore.dev>
In-Reply-To: <569631@nixpkgs.nixlore.dev>
References: <569631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569631#pullrequestreview-5401078475
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Happy to replace `rec` with `finalAttrs`, but, quoting https://github.com/NixOS/nixpkgs-vet/issues/205#issuecomment-4509655350, we shouldn't be adding new uses of `overrideAttrs` or `overridePythonAttrs` and that "absolutely was intended to be a rule". That comment also has some more context about why it's a blanket rule rather than providing exceptions in circumstances such as this one.
