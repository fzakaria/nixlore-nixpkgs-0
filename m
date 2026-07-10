From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: refactor tempdir context manager in test_tmpdir.py
Date: Fri, 10 Jul 2026 15:53:25 +0000
Message-ID: <540017.c4937100593@nixpkgs.nixlore.dev>
In-Reply-To: <540017@nixpkgs.nixlore.dev>
References: <540017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540017#issuecomment-4937100593
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also commented in the issue, some macos issue seems to be responsible for the most recent failure; after a reboot it went away (no other changes).

The original issue / failure is still reproducible on my end (and hydra), so I think it was real, but this PR seems to fix it. Thank you!
