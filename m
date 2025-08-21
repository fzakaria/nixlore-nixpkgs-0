From: "GZGavinZhao" <GZGavinZhao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.3.3 -> 6.4.3
Date: Thu, 21 Aug 2025 20:09:54 +0000
Message-ID: <427944.c3211935196@nixpkgs.nixlore.dev>
In-Reply-To: <427944@nixpkgs.nixlore.dev>
References: <427944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427944#issuecomment-3211935196
X-GitHub-Login: GZGavinZhao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LunNova The following patches are needed for ISA compatibility, in the following order:

- GZGavinZhao/ROCR-Runtime@7c63e7185d8fcf08537a278908946145f6231121
- GZGavinZhao/clr@f675b9b46d9f7bb8e003f4f47f616fa86a0b7a5e
- GZGavinZhao/clr@e7dacf3a49b5ee7ffc5f9f334c616cc2067126c5

Tested with `llama-cpp` on gfx1032 and gfx90c.
