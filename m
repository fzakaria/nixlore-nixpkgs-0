From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cbor: migrate to pyproject
Date: Thu, 16 Jul 2026 09:59:34 +0000
Message-ID: <527332.r4712548109@nixpkgs.nixlore.dev>
In-Reply-To: <527332@nixpkgs.nixlore.dev>
References: <527332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527332#pullrequestreview-4712548109
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Verified the PR merged into current `master` with `nixpkgs-review`. `python3Packages.cbor` builds successfully. The installed package loads its native C extension, and CBOR round-tripping, a known encoding, and rejection of truncated input all work.

PyPI 1.0.0 remains the latest release. Its published source archive still contains no tests, so retaining `doCheck = false` is justified.

Assisted-by: pi coding agent / Mika (OpenAI gpt-5.6-sol)

Reviewed-by: geri1701 <geri1701@users.noreply.github.com>
