From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: llvm.dev
Date: Mon, 27 Oct 2025 16:51:05 +0000
Message-ID: <456247.c3452338225@nixpkgs.nixlore.dev>
In-Reply-To: <456247@nixpkgs.nixlore.dev>
References: <456247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456247#issuecomment-3452338225
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently `NIX_BUILD_CORES` is leaked into the dev output. I don't know how/where this config is used, but it might be on a different machine with a different `NIX_BUILD_CORES`.
