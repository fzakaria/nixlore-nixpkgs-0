From: "MaxWipfli" <MaxWipfli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] insync: fix build
Date: Tue, 03 Nov 2026 14:03:10 +0000
Message-ID: <578975.c6605850729@nixpkgs.nixlore.dev>
In-Reply-To: <578975@nixpkgs.nixlore.dev>
References: <578975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578975#issuecomment-6605850729
X-GitHub-Login: MaxWipfli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Shouldn't we just wait for the patchelf to be patched in the main branch?

When this PR was made, [patchelf v0.19.3](https://github.com/NixOS/patchelf/releases/tag/0.19.3) didn't even exist yet. We can consider waiting, but that would waiting for that version to (1) be merged into `staging` and then (2) waiting until `staging` is merged into `main`. This would take quite some time, right?
