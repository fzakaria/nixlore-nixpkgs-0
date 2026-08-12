From: "caass" <caass@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pandoc: built without Lua support on aarch64-darwin since apple-sdk_26 26.5
Date: Wed, 12 Aug 2026 18:22:13 +0000
Message-ID: <540900.c5270985930@nixpkgs.nixlore.dev>
In-Reply-To: <540900@nixpkgs.nixlore.dev>
References: <540900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540900#issuecomment-5270985930
X-GitHub-Login: caass
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like [hydra build 341797862](https://hydra.nixos.org/build/341797862) succeeded [with the patch included](https://github.com/nixos/nixpkgs/compare/e4bcfb7d42716497405896f2a2885dcfba45753f...79b9861f1ad24e7f299b89f94fc29aee63f6023e#diff-7487de6185f6c863c20ecd88d88c68c94df341f90026a7c51f8b3cdd34fabd79), so IIUC this should mean the issue is fixed. I'll wait to close this out until it lands in `nixpkgs-unstable` and I can verify the cached build once again has these features enabled.
