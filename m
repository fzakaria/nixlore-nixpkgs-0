From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfait: init at 1.2.1
Date: Wed, 11 Nov 2026 13:59:12 +0000
Message-ID: <481455.r5859895724@nixpkgs.nixlore.dev>
In-Reply-To: <481455@nixpkgs.nixlore.dev>
References: <481455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481455#pullrequestreview-5859895724
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

So GitHub's builders that are free for use with public repositories only have 16 GB of RAM and they go OOM with this build.

Built locally with checks enabled:
- Arch: `x86_64-linux`
- Nixpkgs commit: a8e5f71da6c568ce14d0b51475435461a4e54cb1
- Derivation: `/nix/store/qvy82hgdmpq67mj0sf9w8fl2h64ijfyi-cfait-1.2.1.drv`
- Output 1: `/nix/store/60z49b9zr0x6904h6pzl0ii4pjd6qnm7-cfait-1.2.1-gui`
sha256 of bin `47a74e912defb7e0ffdeafb1fd24beb8d5afeaeb220de47fa797aa7558d84436`
- Output 2: `/nix/store/ykgzl8gf5g5nljp43cby6gd8ps59blvm-cfait-1.2.1`
sha256 of bin `0761dafb4acd509749b52c5fea2c378a64a186a1337920768403d1d8133644f3`

Hopefully the build is reproducible, otherwise the hashes are useless. 

Unfortunately, I do not have an `aarch64-linux` machine with enough resources to build this.

Anyhow, it builds on `x86_64-linux` successfully and the diff looks good to me.

Thanks.

Reviewed-by: magicquark <magicquark@users.noreply.github.com>
