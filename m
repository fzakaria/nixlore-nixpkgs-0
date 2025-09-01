From: "vog" <vog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] util-linux: use `systemdLibs`, minor cleanup
Date: Mon, 01 Sep 2025 09:30:16 +0000
Message-ID: <439122.c3241601514@nixpkgs.nixlore.dev>
In-Reply-To: <439122@nixpkgs.nixlore.dev>
References: <439122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439122#issuecomment-3241601514
X-GitHub-Login: vog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol The changes themselves are fine! However:

1. Please rebase your PR on the "staging" branch, because of the many rebuilds it triggers (see also #433641).
2. Please update your PR description to clarify that this PR also performs some code cleanup in addition to the actual change to `systemdLibs` (which are all fine, but should be mentioned early on)
3. Please tick the appropriate check boxes in "Things done", e.g. whether you have successfully built it on the
    `x86_64-linux` platform.
