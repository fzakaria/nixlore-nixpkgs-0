From: "YoshiRulz" <YoshiRulz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: assetripper: opening files not possible
Date: Wed, 28 Jan 2026 16:38:24 +0000
Message-ID: <484171.c3812397615@nixpkgs.nixlore.dev>
In-Reply-To: <484171@nixpkgs.nixlore.dev>
References: <484171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484171#issuecomment-3812397615
X-GitHub-Login: YoshiRulz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1.3.10 should fix the crashing (thanks to @LordXerus for filing AssetRipper/AssetRipper#2091).
Though I'm not a fan of [how it was fixed](https://github.com/AssetRipper/AssetRipper.NativeDialogs/commit/63278e1a51a9988f419c7b468eaf3cf1286ba76d), making the file picker GUIs inaccessible.
