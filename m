From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/printers: collect provisioning into CUPS' `ExecStartPost`
Date: Tue, 15 Sep 2026 17:19:33 +0000
Message-ID: <558981.c5684774674@nixpkgs.nixlore.dev>
In-Reply-To: <558981@nixpkgs.nixlore.dev>
References: <558981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558981#issuecomment-5684774674
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 558981 --additional-package cups.tests`
Commit: `1122c04883cd71fe9a52f5186dad35ec4131c119`

---
### `x86_64-linux`

  ⏩ 2 packages blacklisted:

- tests.nixos-functions.nixos-test
- nixos-install-tools

  ✅ 5 tests built:

- cups.tests.cups-pdf
- cups.tests.printing-service-notcp
- cups.tests.printing-socket-notcp
- cups.tests.printing-service
- cups.tests.printing-socket
