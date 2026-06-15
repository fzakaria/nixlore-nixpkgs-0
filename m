From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-pam: 1.7.1 -> 1.7.2
Date: Mon, 15 Jun 2026 23:30:17 +0000
Message-ID: <531929.c4713354541@nixpkgs.nixlore.dev>
In-Reply-To: <531929@nixpkgs.nixlore.dev>
References: <531929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531929#issuecomment-4713354541
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review --package linux-pam --package linux-pam.passthru.tests`
Commit: `45a080fcd871b4afab23a00deebe35af26267f68`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- linux-pam.passthru.tests.pam-u2f

  :white_check_mark: 5 packages built:

- linux-pam
- linux-pam.passthru.tests.pam-lastlog
- linux-pam.passthru.tests.pam-oath-login
- linux-pam.passthru.tests.shadow
- linux-pam.passthru.tests.sssd-ldap

Tested cherry-picked on top of master
#532116 fixes pam-u2f
