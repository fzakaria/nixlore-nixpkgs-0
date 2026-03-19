From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd: 259.5 -> 260.1
Date: Thu, 19 Mar 2026 11:09:50 +0000
Message-ID: <501049.rc2959337791@nixpkgs.nixlore.dev>
In-Reply-To: <501049.rc2957824708@nixpkgs.nixlore.dev>
References: <501049@nixpkgs.nixlore.dev> <501049.rc2957824708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501049#discussion_r2959337791
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-homed.nix b/nixos/tests/systemd-homed.nix

I think I found a way, I'll push it here shortly.

I think this was actually already broken since 259, but I need to verify, because it's weird that we didn't notice back then. If it is the case, then I'll commit the fix separately to master to fix the test.
