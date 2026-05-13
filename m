From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] hdf5: enable szip with libaec
Date: Wed, 13 May 2026 05:56:07 +0000
Message-ID: <509836.c4437797189@nixpkgs.nixlore.dev>
In-Reply-To: <509836@nixpkgs.nixlore.dev>
References: <509836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509836#issuecomment-4437797189
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This merge broke `netcdf` build:
https://hydra.nixos.org/build/328852032/nixlog/1/tail
/cc the containing staging-next PR https://github.com/NixOS/nixpkgs/pull/517946
Updating to the latest [release](https://github.com/Unidata/netcdf-c/releases) doesn't fix this.
