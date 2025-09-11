From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadowsocks-qtun-plugin: init at 0.3.0
Date: Thu, 11 Sep 2025 20:31:58 +0000
Message-ID: <440323.c3282539183@nixpkgs.nixlore.dev>
In-Reply-To: <440323@nixpkgs.nixlore.dev>
References: <440323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440323#issuecomment-3282539183
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> not entirely sure why, on my local build I have different cargo hash than the one from OfBorg.
> 
> ```
> error: hash mismatch in fixed-output derivation '/nix/store/is4hxv9zypi35wa0mfkm818zr4gdkmhj-shadowsocks-qtun-plugin-0.3.0-unstable-09-06-2025-vendor.tar.gz.drv':
>          specified: sha256-cQVwcHRrTSW+Ny2+GcU6nXmibxEbwb4pSdUTfJUBRdA=
>             got:    sha256-BqtR5P2Bi4blw32EDvWIgRtR9tVck3OgwkEs54IY+Hc=
> error: 1 dependencies of derivation '/nix/store/5fx5yijl9rrxw1843v426r0nfxjm3k4s-shadowsocks-qtun-plugin-0.3.0-unstable-09-06-2025.drv' failed to build
> ```

Are you on macos, or some special filesystem?
