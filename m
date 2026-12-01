From: "Marc55s" <Marc55s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wamr: 2.4.4 -> 2.4.6
Date: Tue, 01 Dec 2026 21:25:48 +0000
Message-ID: <596245.r6140434816@nixpkgs.nixlore.dev>
In-Reply-To: <596245@nixpkgs.nixlore.dev>
References: <596245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596245#pullrequestreview-6140434816
X-GitHub-Login: Marc55s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Reviewed the version bump and the separate updateScript commit.

- Ran nixpkgs-review: built on x86_64-linux, no new failures.
- Tested the package: `iwasm --version` works correctly.
- Checked the diff: version and hash match the upstream tag, meta unchanged.
- Tested the updateScript locally: the `--version-regex` only matches release tags (WAMR-x.y.z) and picks up the version correctly.

LGTM.

Reviewed-by: Marc55s <Marc55s@users.noreply.github.com>
