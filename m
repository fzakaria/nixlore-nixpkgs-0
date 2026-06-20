From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: coredump on amdgpu
Date: Sat, 20 Jun 2026 00:05:07 +0000
Message-ID: <523714.c4755555397@nixpkgs.nixlore.dev>
In-Reply-To: <523714@nixpkgs.nixlore.dev>
References: <523714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523714#issuecomment-4755555397
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue seems to be fixed for me with the June 10th steam client update (Steam Version 1781041600), can anyone else confirm? I'm on `'github:nixos/nixpkgs/9ae611a455b90cf061d8f332b977e387bda8e1ca' (2026-06-10)` and niri for reference.

Specifically the issues for me had been with hardware-accelerated HEVC background recording or game streaming, h264 streaming was working fine, I was going to test if h264 background recording worked but everything appears to be working now, including with HEVC.
