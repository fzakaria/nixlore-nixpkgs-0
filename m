From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsync: enable strictDeps
Date: Sun, 31 May 2026 11:22:49 +0000
Message-ID: <525750.r4396778278@nixpkgs.nixlore.dev>
In-Reply-To: <525750@nixpkgs.nixlore.dev>
References: <525750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525750#pullrequestreview-4396778278
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

On x86_64-linux the output is bit-for-bit identical. And for `pkgsCross.aarch64-multiplatform.rsync` it actually fixes `rsync-ssl`'s shebang from `#!/usr/bin/env bash` to `#!/nix/store/24yl22pwvn8359rfaizyy2h3r5896y82-bash-aarch64-unknown-linux-gnu-5.3p9/bin/bash`

Reviewed-by: SandaruKasa <SandaruKasa@users.noreply.github.com>
