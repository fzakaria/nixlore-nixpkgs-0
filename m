From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: use cargoHash from finalAttrs
Date: Sat, 20 Dec 2025 01:37:50 +0000
Message-ID: <472287.c3677193399@nixpkgs.nixlore.dev>
In-Reply-To: <472287@nixpkgs.nixlore.dev>
References: <472287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472287#issuecomment-3677193399
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally we'd allow overriding both `cargoDeps` and `cargoHash`, with the overriding `cargoDeps` take precedence over `fetchCargoVendor { hash = overriding cargoHash; }`.
