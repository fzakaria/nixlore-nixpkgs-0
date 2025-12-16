From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tun2proxy: Move the library files to the lib output
Date: Tue, 16 Dec 2025 14:59:46 +0000
Message-ID: <471358.r3583543476@nixpkgs.nixlore.dev>
In-Reply-To: <471358@nixpkgs.nixlore.dev>
References: <471358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471358#pullrequestreview-3583543476
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I may be wrong but I believe that you should declare a new output `dev` and then put

- `tun2proxy.h` in `$dev/include`
- `libtun2proxy.a` in `$dev/lib/`
-  `libtun2proxy.so` in `$out/lib`
