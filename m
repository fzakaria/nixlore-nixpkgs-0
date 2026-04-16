From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [25.11] linux_7_0: init at 7.0
Date: Thu, 16 Apr 2026 07:46:35 +0000
Message-ID: <509596.c4258263265@nixpkgs.nixlore.dev>
In-Reply-To: <509596@nixpkgs.nixlore.dev>
References: <509596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509596#issuecomment-4258263265
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke eval!   The (aarch64) ISO is failing with
> error: Package ‘bcachefs-7.0-1.36.1’ in /tmp/nixpkgs/pkgs/by-name/bc/bcachefs-tools/kernel-module.nix:37 is marked as broken, refusing to evaluate.
