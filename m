From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calamares-nixos-extensions: add filesystem type chooser with btrfs support
Date: Wed, 11 Mar 2026 23:03:14 +0000
Message-ID: <475297.c4042784654@nixpkgs.nixlore.dev>
In-Reply-To: <475297@nixpkgs.nixlore.dev>
References: <475297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475297#issuecomment-4042784654
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The extra BIOS boot partition added in this PR is unnecessary and creates an unused partition on EFI systems, wasting space. Removing it here: #499070
