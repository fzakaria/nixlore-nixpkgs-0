From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skypilot: patch CVE-2026-13482
Date: Wed, 01 Jul 2026 05:57:43 +0000
Message-ID: <537116.c4850708740@nixpkgs.nixlore.dev>
In-Reply-To: <537116@nixpkgs.nixlore.dev>
References: <537116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537116#issuecomment-4850708740
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have moved to vendored patch as `fetchpatch` fails (https://github.com/NixOS/nixpkgs/pull/537116#issuecomment-4850487792), one of the file fails to be patched. (sky/clouds/nebius.py). This patch can be removed on next bump.
