From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwupd: move EFI app location in /run
Date: Wed, 27 May 2026 18:28:12 +0000
Message-ID: <524756.r4375000209@nixpkgs.nixlore.dev>
In-Reply-To: <524756@nixpkgs.nixlore.dev>
References: <524756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524756#pullrequestreview-4375000209
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This will need a tmpfiles rule to copy (or symlink) the unsigned fwupd-efi app to /run/fwupd-efi so that fwupd can find it there when using a non-SB boot loader.
