From: "stelcodes" <stelcodes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: 258.3 -> 259
Date: Thu, 18 Dec 2025 16:47:25 +0000
Message-ID: <472008.c3671180410@nixpkgs.nixlore.dev>
In-Reply-To: <472008@nixpkgs.nixlore.dev>
References: <472008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472008#issuecomment-3671180410
X-GitHub-Login: stelcodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please backport this if possible to fix the nasty systemd-boot bug (#461676) currently affecting stable. It led to bad bootloader entries on my machine that ended up in a rescue shell. The supposed fix (https://github.com/systemd/systemd/pull/39715) was released in v259. Thanks so much to everyone working on this 👍

EDIT: I just dug around and found out the patch was also released last week in v258.3 so that could be another option. Not sure how NixOS handles systemd upgrades.
