From: "Nyxvectar" <Nyxvectar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dingtalk: init linux at 8.1.0.6021101 and darwin at 8.2.10
Date: Wed, 01 Oct 2025 03:38:33 +0000
Message-ID: <431371.c3354600379@nixpkgs.nixlore.dev>
In-Reply-To: <431371@nixpkgs.nixlore.dev>
References: <431371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431371#issuecomment-3354600379
X-GitHub-Login: Nyxvectar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think there is no need to give up, we can use the library inside the deb without relying on the openssl_1_1 package. Although it still uses an outdated library, this is common for unfree packages.

Now it kept the bundled `libgtkglext-x11-1.0.so.0` library that comes with the Dingtalk package and added the dependencies it has(`libXt`, `libXmu`, `pango`), then as expected, we removed the directly dependence of `openssl` & `gnome2`
