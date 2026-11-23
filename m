From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nixos/amazon-image: grow the root partition with systemd-repart
Date: Mon, 23 Nov 2026 08:52:42 +0000
Message-ID: <590320.c7095951220@nixpkgs.nixlore.dev>
In-Reply-To: <590320@nixpkgs.nixlore.dev>
References: <590320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590320#issuecomment-7095951220
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> growpart comes from cloud-utils, whose output also ships the Python ec2metadata. On the read-only erofs image without Nix from https://github.com/NixOS/nixpkgs/pull/590219, the only other Python user is amazon-ec2-utils' ebsnvme-id, which https://github.com/NixOS/nixpkgs/pull/590319 replaces. With both PRs on top of https://github.com/NixOS/nixpkgs/pull/590219, that image goes from 1022.8 MiB to 887.7 MiB without Python. On master's default image this drops cloud-utils and saves 1 MiB, and Python stays for nixos-rebuild-ng and others.

This is orthogonal to what this PR is doing. Please remove it from the description too
