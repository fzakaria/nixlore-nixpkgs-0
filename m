From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ceph: Build with Python 3.12
Date: Sun, 30 Nov 2025 21:51:27 +0000
Message-ID: <455889.c3593560742@nixpkgs.nixlore.dev>
In-Reply-To: <455889@nixpkgs.nixlore.dev>
References: <455889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455889#issuecomment-3593560742
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess one thing I could try is applying most of the _55 entire patches_ that Proxmox does. It's for nearly the same version.

My guess is we'll still need a few of our own, and leaving out the Debian-specific ones, but they seemed to address some of the cases that the Arch patch did not.
