From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] laszip_2: build with autoreconfHook
Date: Sun, 21 Sep 2025 22:50:48 +0000
Message-ID: <445081.c3316316513@nixpkgs.nixlore.dev>
In-Reply-To: <445081@nixpkgs.nixlore.dev>
References: <445081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445081#issuecomment-3316316513
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also need to patch liblas's findLASZIP since the header are installed in $out/include instead of $out/include/laszip

see: https://github.com/libLAS/libLAS/pull/230
