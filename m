From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "qemu: disable debug info on aarch64-linux"
Date: Tue, 10 Feb 2026 18:42:48 +0000
Message-ID: <443557.c3880031527@nixpkgs.nixlore.dev>
In-Reply-To: <443557@nixpkgs.nixlore.dev>
References: <443557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443557#issuecomment-3880031527
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't seem to rebuild many packages, but it rebuilds many NixOS tests.  `staging-nixos` is the best target for that.
