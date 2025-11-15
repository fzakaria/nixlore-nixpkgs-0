From: "CaffeinatedOpe" <CaffeinatedOpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rpi-imager: error: builder for '/nix/store/...-rpi-imager-1.9.4.drv' failed with exit code 1
Date: Sat, 15 Nov 2025 16:05:53 +0000
Message-ID: <461249.c3536626189@nixpkgs.nixlore.dev>
In-Reply-To: <461249@nixpkgs.nixlore.dev>
References: <461249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461249#issuecomment-3536626189
X-GitHub-Login: CaffeinatedOpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was also able to run the program in a shell via `nix-shell -p rpi-imager -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/master.tar.gz`, and it appears to be functioning as expected.
