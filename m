From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions.nix_2_31: Add patch for SRI hash formatting fix
Date: Mon, 08 Dec 2025 10:53:56 +0000
Message-ID: <468208.c3626314109@nixpkgs.nixlore.dev>
In-Reply-To: <468208@nixpkgs.nixlore.dev>
References: <468208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468208#issuecomment-3626314109
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is what broke `nix` build on *-darwin, e.g. see
https://hydra.nixos.org/build/316056678
