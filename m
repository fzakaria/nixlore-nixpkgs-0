From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: disable pie on aarch64-linux minimal
Date: Sat, 30 Aug 2025 08:46:54 +0000
Message-ID: <438265.c3239110143@nixpkgs.nixlore.dev>
In-Reply-To: <438265@nixpkgs.nixlore.dev>
References: <438265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438265#issuecomment-3239110143
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, it might be surprising that `python3Minimal.aarch64-linux` will be without PIE, contrary to other combinations, but it's good not to block the others on this, I guess.  Ideally we could omit PIE just for the bootstrapping version and not the final `python3Minimal`.  At least assuming that PIE is significant in this case (e.g. from security perspective).
