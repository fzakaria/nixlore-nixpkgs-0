From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gcc-unwrapped: enable static-pie by default for static builds
Date: Sat, 02 May 2026 19:47:36 +0000
Message-ID: <515233.r4215433228@nixpkgs.nixlore.dev>
In-Reply-To: <515233@nixpkgs.nixlore.dev>
References: <515233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515233#pullrequestreview-4215433228
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

A very neat solution.

Tested with:
```bash
> nix-build -A nixStatic
🕐 🕑 🕒 🕓 
> file $(readlink -f result/bin/nix)
/nix/store/pydp93m2hcr3m8vakhhipp7zn7r2a0vv-nix-static-x86_64-unknown-linux-musl-2.34.6/bin/nix: ELF 64-bit LSB pie executable, x86-64, version 1 (SYSV), static-pie linked, not stripped
🎉
```

Reviewed-by: tobim <tobim@users.noreply.github.com>
