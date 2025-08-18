From: "kitgxrl" <kitgxrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pds, nixos/pds: rename to bluesky-pds
Date: Mon, 18 Aug 2025 22:51:48 +0000
Message-ID: <434861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434861
X-GitHub-Login: kitgxrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, I believe that the `pds` package and and the corresponding module are inaccurately named and should be changed.

Currently, the `pds` package and module is for the [Bluesky PDS](https://github.com/bluesky-social/pds). However, PDS is a more broad term that can refer to any software as [defined by ATProto](https://atproto.com/guides/glossary#pds-personal-data-server), some other examples being [DavidBuchanan314/millipds](https://github.com/DavidBuchanan314/millipds) and [haileyok/cocoon](https://github.com/haileyok/cocoon). I believe both should be renamed to more accurately reflect the software that is being packaged and run. 

My recommendation would be for both the package and module be changed from `pds` to `bluesky-pds`

Maintainer: @t4ccer

---
GitHub: https://github.com/NixOS/nixpkgs/issues/434861
