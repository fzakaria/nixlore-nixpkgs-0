From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fasm: migrate to by-name
Date: Thu, 03 Dec 2026 21:30:04 +0000
Message-ID: <594204.r6178830147@nixpkgs.nixlore.dev>
In-Reply-To: <594204@nixpkgs.nixlore.dev>
References: <594204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594204#pullrequestreview-6178830147
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

When cross-compiling from x86-64 to i686, this changes the bootstrap assembler from 64-bit to 32-bit, so the builder would need 32-bit support

If we are gonna move this let’s keep the 64-bit bootstrap assembler for this cross-build

---

Please also squash all into a single commit so `fasm` builds at every commit
