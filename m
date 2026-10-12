From: "liquidnya" <liquidnya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: add package override config
Date: Mon, 12 Oct 2026 16:43:42 +0000
Message-ID: <556141.c6128580537@nixpkgs.nixlore.dev>
In-Reply-To: <556141@nixpkgs.nixlore.dev>
References: <556141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556141#issuecomment-6128580537
X-GitHub-Login: liquidnya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased the PR and changed the example to use `systemdMinimal` and I have tested this change by cherry-picking my commit to nixos-unstable (6510408d147d8c5e6d76043e899e9251756f6a75), re-installing the bootloader and rebooting the system.
