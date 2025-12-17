From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ed: 1.22.2 -> 1.22.3
Date: Wed, 17 Dec 2025 07:57:48 +0000
Message-ID: <466552.c3664119639@nixpkgs.nixlore.dev>
In-Reply-To: <466552@nixpkgs.nixlore.dev>
References: <466552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466552#issuecomment-3664119639
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This won't build on *-darwin, breaking stdenv.  See e.g. https://hydra.nixos.org/eval/1821164
