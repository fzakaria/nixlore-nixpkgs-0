From: "non-bin" <non-bin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: orca-slicer: crashes on startup
Date: Tue, 01 Sep 2026 08:43:05 +0000
Message-ID: <543013.c5491348959@nixpkgs.nixlore.dev>
In-Reply-To: <543013@nixpkgs.nixlore.dev>
References: <543013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/543013#issuecomment-5491348959
X-GitHub-Login: non-bin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting `"installed_networking": false` then installing v01.10.01.01 of the network plugin fixed it for me, even after restarting
