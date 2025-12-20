From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: use cargoHash from finalAttrs
Date: Sat, 20 Dec 2025 03:08:01 +0000
Message-ID: <472287.c3677310321@nixpkgs.nixlore.dev>
In-Reply-To: <472287@nixpkgs.nixlore.dev>
References: <472287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472287#issuecomment-3677310321
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ideally we'd allow overriding both `cargoDeps` and `cargoHash`, with the overriding `cargoDeps` take precedence over `fetchCargoVendor { hash = overriding cargoHash; }`.

So we are limiting the overrideAttrs interface to `cargoHash` and `cargoHash` (and the shared unpacking and patcching attributes). Is that correct?
