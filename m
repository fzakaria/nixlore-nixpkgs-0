From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mstpd: 0.0.8 -> 0.1.0 (fixes nixosTests.containers-restart_networking)
Date: Sat, 31 Jan 2026 05:39:46 +0000
Message-ID: <476636.c3827573422@nixpkgs.nixlore.dev>
In-Reply-To: <476636@nixpkgs.nixlore.dev>
References: <476636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476636#issuecomment-3827573422
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Patryk27 
This [patch](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/kernel/bridge-stp-helper.patch) is applied to the kernels in nixpkgs, which changes it to use whatever is at `/run/current-system/sw/bin/bridge-stp` instead.
