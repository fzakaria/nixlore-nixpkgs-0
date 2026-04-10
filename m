From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: enable CONFIG_HW_RANDOM to be built-in
Date: Fri, 10 Apr 2026 18:09:15 +0000
Message-ID: <508694.r4091627708@nixpkgs.nixlore.dev>
In-Reply-To: <508694@nixpkgs.nixlore.dev>
References: <508694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508694#pullrequestreview-4091627708
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks reasonable to me, ArchLinux & Fedora also do this.

Kernel changes with 500+ rebuilds can go to `staging-nixos` btw, that means it'll land faster in master & unstable. See https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-rebuilding-all-nixos-tests for a bit more context.
