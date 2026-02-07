From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvtop: 3.2.0 -> 3.3.1
Date: Sat, 07 Feb 2026 12:33:24 +0000
Message-ID: <487891.rc2777493204@nixpkgs.nixlore.dev>
In-Reply-To: <487891.patch.57cd1b2c88d4@nixpkgs.nixlore.dev>
References: <487891@nixpkgs.nixlore.dev> <487891.patch.57cd1b2c88d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487891#discussion_r2777493204
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/nvtop/build-nvtop.nix b/pkgs/tools/system/nvtop/build-nvtop.nix

```suggestion
    (cmakeBool "ROCKCHIP_SUPPORT" rockchip)
    (cmakeBool "METAX_SUPPORT" metax)
    (cmakeBool "ENFLAME_SUPPORT" enflame)
```

I think we could add these new GPU families that are now supported by default in nvtop: https://github.com/Syllo/nvtop/compare/3.2.0...3.3.1
