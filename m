From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: avoid crashing when fds are closed during switch by using `systemd-run --wait --verbose` instead of `systemd-run --pipe`
Date: Sat, 26 Sep 2026 22:31:44 +0000
Message-ID: <506897.r5327744536@nixpkgs.nixlore.dev>
In-Reply-To: <506897@nixpkgs.nixlore.dev>
References: <506897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506897#pullrequestreview-5327744536
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested local case, this PR seems to break colorisation for some of my output (e.g., "✓" from signing Limine bootloader used to be green before this PR for example). But I am not sure this will be a big issue, and breaking remote deployment is definitely the more concerning issue here.

Reviewed-by: thiagokokada <thiagokokada@users.noreply.github.com>
