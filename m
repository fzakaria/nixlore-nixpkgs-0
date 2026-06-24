From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: add `shell_interact()` support for nspawn containers
Date: Wed, 24 Jun 2026 14:39:01 +0000
Message-ID: <512771.r4563201655@nixpkgs.nixlore.dev>
In-Reply-To: <512771@nixpkgs.nixlore.dev>
References: <512771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512771#pullrequestreview-4563201655
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

For me, the docs are fine now (and I could verify the functionality).

If you want to provide a better usability for the edge cases, it would make sense to catch the error and explain on stdout why it happens. (Similarly to how we handle required but missing `/dev/net` in `nixos/modules/virtualisation/nspawn-container/run-nspawn/src/run_nspawn/__init__.py`.)

Reviewed-by: kmein <kmein@users.noreply.github.com>
