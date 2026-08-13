From: "Airzh1124" <Airzh1124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flashinfer-python: rename from flashinfer
Date: Thu, 13 Aug 2026 15:19:29 +0000
Message-ID: <552305.rc3776631675@nixpkgs.nixlore.dev>
In-Reply-To: <552305.rc3776481961@nixpkgs.nixlore.dev>
References: <552305@nixpkgs.nixlore.dev> <552305.rc3776481961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552305#discussion_r3776631675
X-GitHub-Login: Airzh1124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flashinfer-python/default.nix b/pkgs/development/python-modules/flashinfer-python/default.nix

Thanks, fixed. I renamed the package attribute and directory to `flashinfer-python`, updated the `vllm` and `release-cuda` references, and kept `flashinfer` as a warning alias for compatibility. I also re-ran `nixpkgs-review` with CUDA enabled; both the Python 3.13 and 3.14 variants build successfully.

This reply was prepared with assistance from Codex (GPT-5).
