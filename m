From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcache-tools: 1.0.8 -> 1.1
Date: Fri, 12 Sep 2025 16:36:14 +0000
Message-ID: <441847.c3286007262@nixpkgs.nixlore.dev>
In-Reply-To: <441847@nixpkgs.nixlore.dev>
References: <441847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441847#issuecomment-3286007262
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new commit adds an extra "udevadm settle" before the failing line. (and adds the nixos-test to the package.nix file too)
I was able to replicate the issue on GitHub Action runner, and by applying the patch, I got the test to succeed.
