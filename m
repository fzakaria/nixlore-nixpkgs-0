From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_rocmPackages_7.2.3_=E2=86=92_10.1?=
Date: Tue, 27 Oct 2026 00:10:30 +0000
Message-ID: <563157.c6430384137@nixpkgs.nixlore.dev>
In-Reply-To: <563157@nixpkgs.nixlore.dev>
References: <563157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563157#issuecomment-6430384137
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://lunnova.dev/articles/nixos-nixpkgs-rocm-usage/ has more details. If you're building from a local checkout you can edit `pkgs/development/rocm-modules/clr/default.nix` to replace `localGpuTargets ? null,` with `localGpuTargets ? [ "gfx...." ]`. 

I haven't measured the disk usage. It's likely to be less than the 200GB number in therock but I can't say how much.
