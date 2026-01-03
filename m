From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa: relies on executable names in driconf
Date: Sat, 03 Jan 2026 22:13:47 +0000
Message-ID: <476721.c3707404815@nixpkgs.nixlore.dev>
In-Reply-To: <476721@nixpkgs.nixlore.dev>
References: <476721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476721#issuecomment-3707404815
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So Falcon makes me believe `--inherit-argv0` is sufficient, cause that's what it's doing, and it works:

 /nix/store/gi00yvac0l0ldyjc6h0f9krln57ig17p-falkon-25.12.0/bin/falkon is a binary wrapper, with `--inherit-argv0`, calling `/nix/store/gi00yvac0l0ldyjc6h0f9krln57ig17p-falkon-25.12.0/bin/.falkon-wrapped`.

The workaround gets applied, I do see "AGX G13/G14" in https://browserleaks.com/webgl.

Edit: same for Konqueror.
