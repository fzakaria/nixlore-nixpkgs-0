From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.google-cloud-storage-control: 1.9.0 -> 1.10.0
Date: Tue, 17 Mar 2026 14:40:42 +0000
Message-ID: <495086.c4075487215@nixpkgs.nixlore.dev>
In-Reply-To: <495086@nixpkgs.nixlore.dev>
References: <495086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495086#issuecomment-4075487215
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, it's breaking now, probably because of protobuf update:
https://hydra.nixos.org/build/323950375/nixlog/3/tail

/cc the corresponding staging-next PR #497493
