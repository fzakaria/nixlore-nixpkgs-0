From: "jbgi" <jbgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_jitterentropy-rngd:_fix_systemd_service_to_allo?= =?utf-8?q?w_mlock_and_restict_ml=E2=80=A6?=
Date: Thu, 03 Dec 2026 14:43:54 +0000
Message-ID: <523359.c7381934960@nixpkgs.nixlore.dev>
In-Reply-To: <523359@nixpkgs.nixlore.dev>
References: <523359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523359#issuecomment-7381934960
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The empty `LimitMEMLOCK` induces the following warning in logs:
```
Failed to parse LimitMEMLOCK=, ignoring: Invalid argument
```
