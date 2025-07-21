From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] railway-wallet: 5.19.4 -> 5.22.3
Date: Mon, 21 Jul 2025 20:06:47 +0000
Message-ID: <426880.c3098455505@nixpkgs.nixlore.dev>
In-Reply-To: <426880@nixpkgs.nixlore.dev>
References: <426880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426880#issuecomment-3098455505
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> not sure if this is the right way to get the hash, but this is what i found and did from my searching around:
> 
> ```shell
> $ nix-prefetch-url --print-path https://github.com/Railway-Wallet/Railway-Wallet/releases/download/v5.22.3/Railway-v5.22.3-linux-x86_64.AppImage
> 1mv23mwkz7468qvhzdb92ahz25vr2f0ihxvmc38qgh697iiphjv3
> /nix/store/fr9r2hvbp0pndjad2qrq4z7wnygz43dx-Railway-v5.22.3-linux-x86_64.AppImage
> $ nix-hash --type sha256 --flat --sri /nix/store/fr9r2hvbp0pndjad2qrq4z7wnygz43dx-Railway-v5.22.3-linux-x86_64.AppImage
> sha256-Y0t4YzzJwIfRYHV3GIETeRfxoRJptQ83RoacP3kdYtc=
> ```

Or, just replace the hash with an empty string, build the package, and check the hash mismatch message for the correct hash.
