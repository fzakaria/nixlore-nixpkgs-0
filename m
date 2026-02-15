From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.vllm: fix rocm build
Date: Sun, 15 Feb 2026 18:07:12 +0000
Message-ID: <487987.rc2809774051@nixpkgs.nixlore.dev>
In-Reply-To: <487987.patch.fb6aa28a5360@nixpkgs.nixlore.dev>
References: <487987@nixpkgs.nixlore.dev> <487987.patch.fb6aa28a5360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487987#discussion_r2809774051
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix

Does it still need ROCM_HOME?
