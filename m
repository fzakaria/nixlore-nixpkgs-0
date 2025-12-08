From: "oliverpool" <oliverpool@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/security.tpm2: cannot use TPM for ssh login /var/lib/tpm2-tss/keystore/policy not found
Date: Mon, 08 Dec 2025 18:54:20 +0000
Message-ID: <468033.c3628566716@nixpkgs.nixlore.dev>
In-Reply-To: <468033@nixpkgs.nixlore.dev>
References: <468033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468033#issuecomment-3628566716
X-GitHub-Login: oliverpool
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently some Archlinux users had the same issue https://gitlab.archlinux.org/archlinux/packaging/packages/openssh/-/issues/23

Solved with some openssl patching (until 10.3 is available apparently): https://gitlab.archlinux.org/archlinux/packaging/packages/openssh/-/commit/181b9d03ddd3721ede243dd86ff7cd0fc5e7f9fa
