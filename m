From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: Fix cross
Date: Wed, 10 Dec 2025 13:24:44 +0000
Message-ID: <469584.c3637077926@nixpkgs.nixlore.dev>
In-Reply-To: <469584@nixpkgs.nixlore.dev>
References: <469584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469584#issuecomment-3637077926
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (or is that maybe a consequence of #456138, and I just didn't try since then?)

That shouldn't have affected this since there's no splicing involved https://github.com/NixOS/nixpkgs/blob/4a34230d639a548889844a5f08b9560173285f28/pkgs/build-support/cc-wrapper/default.nix#L423
