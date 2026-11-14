From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-authentication-service: 1.28.0 -> 1.29.0
Date: Sat, 14 Nov 2026 20:17:51 +0000
Message-ID: <587740.c6883612319@nixpkgs.nixlore.dev>
In-Reply-To: <587740@nixpkgs.nixlore.dev>
References: <587740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587740#issuecomment-6883612319
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Cool, `nix-build -A matrix-authentication-service.pnpmDeps --check` twice is OK.
> 
> Can you export the store-path you get hash failures for somehow such that I can go diffoscope it, please?

I can reliably get sha256-G0Joi6zzwO9E3R/GhA6f6db50jkf67g1xqjdn8OV+FA= on x86_64-linux locally, it's pretty huge though: `789M	matrix-authentication-service-pnpm-deps.nar`, result of `find . -type f -exec sha256sum {} +` from extracted `pnpm-store.tar.zst` is here: https://pb.nichi.co/actual-forum-corn
