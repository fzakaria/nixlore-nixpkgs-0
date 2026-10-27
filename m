From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_rocmPackages_7.2.3_=E2=86=92_10.1?=
Date: Tue, 27 Oct 2026 08:55:17 +0000
Message-ID: <563157.c6437654538@nixpkgs.nixlore.dev>
In-Reply-To: <563157@nixpkgs.nixlore.dev>
References: <563157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563157#issuecomment-6437654538
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Possible back port for the `openmp` issue with `rocprofiler-sdk`:
https://github.com/randomizedcoder/nixpkgs/blob/e89558d595225db803b9baa7afb46bfccb767327/pkgs/development/rocm-modules/10/rocprofiler-sdk/ompt-explicit-tool.patch
Host pr it's pulled from includes more changes so additional validation is needed.
