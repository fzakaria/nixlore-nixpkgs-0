From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iwe: 0.19.1 -> 0.29.3
Date: Sun, 01 Nov 2026 21:54:24 +0000
Message-ID: <581693.r5730453592@nixpkgs.nixlore.dev>
In-Reply-To: <581693@nixpkgs.nixlore.dev>
References: <581693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581693#pullrequestreview-5730453592
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. source hash matches iwe-v0.29.3, full build incl. checks passes on x86_64-linux (tests that need git work with gitMinimal). `iwe init`, `tree` and `normalize` work on a small notes dir. small thing: `iwes --version` starts the LSP server and `iwec` hangs, so versionCheckHook only covers `iwe`. big jump from 0.19, could you add a changelog link to the description?

Reviewed-by: kamadorueda <kamadorueda@users.noreply.github.com>
