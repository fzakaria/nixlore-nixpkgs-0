From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dorion: build with pnpm 10
Date: Fri, 03 Jul 2026 09:35:38 +0000
Message-ID: <537778.c4874844924@nixpkgs.nixlore.dev>
In-Reply-To: <537778@nixpkgs.nixlore.dev>
References: <537778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537778#issuecomment-4874844924
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure why you don't get broken with nixpkgs-review:

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 537778`
Commit: `7b452b5d39284b6b3d1a89abddd8592b1fc44bd3`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- dorion

The problem is `dorion` depends on `shelter` (since 82c1517ecf9d) that depends on insecure `pnpm_9`.
Edit: it recently got merged in https://github.com/NixOS/nixpkgs/pull/490308
