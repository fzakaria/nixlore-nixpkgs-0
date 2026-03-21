From: "CathalMullan" <CathalMullan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.fetchCargoVendor: de-duplicate git sources by selector
Date: Sat, 21 Mar 2026 18:05:57 +0000
Message-ID: <501979.c4103857983@nixpkgs.nixlore.dev>
In-Reply-To: <501979@nixpkgs.nixlore.dev>
References: <501979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501979#issuecomment-4103857983
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, new approach is to de-dupe git sources by selector, which matches upstream `cargo vendor` behavior.
