From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvmPackages.lld: LLD 21 (`lld_21`) compiled with GCC 16 (`gcc16`) results in a broken linker during partial linking
Date: Wed, 14 Oct 2026 12:57:29 +0000
Message-ID: <571232.c6168871768@nixpkgs.nixlore.dev>
In-Reply-To: <571232@nixpkgs.nixlore.dev>
References: <571232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/571232#issuecomment-6168871768
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running the repro script with `AFFECTED=github:NixOS/nixpkgs/refs/pull/568680/head` confirmed that PR #568680 addresses this issue.

- PR #568680

PR #568680 is merged, but lands on the `staging` branch.
Users and downstream projects will need to wait for it to land onto the `master` branch.

Alyssa Ross's pr-tracker: https://nixpk.gs/pr-tracker.html?pr=568680
