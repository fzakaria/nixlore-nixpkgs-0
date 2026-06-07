From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libkrun-efi: 1.18.0 -> 1.19.0
Date: Sun, 07 Jun 2026 17:55:14 +0000
Message-ID: <528610.c4643466424@nixpkgs.nixlore.dev>
In-Reply-To: <528610@nixpkgs.nixlore.dev>
References: <528610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528610#issuecomment-4643466424
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/330627844

the snouty failure seem sandbox related, i only have a remote darwin builder, could you look into this failure? perhaps a sneaky little `__darwinAllowLocalNetworking` is all that is needed
