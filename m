From: "ninelore" <ninelore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python314Packages.ifcopenshell
Date: Sun, 13 Sep 2026 16:15:22 +0000
Message-ID: <562782.c5654458572@nixpkgs.nixlore.dev>
In-Reply-To: <562782@nixpkgs.nixlore.dev>
References: <562782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/562782#issuecomment-5654458572
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems like it's some sort of error with the boostlibs patching?

No, since the patch is only applied on loongarch (`lib.optional (stdenv.hostPlatform.isLoongArch64)`)
