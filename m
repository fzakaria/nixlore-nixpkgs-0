From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb*: move CXXFLAGS into env for structuredAttrs
Date: Sat, 21 Feb 2026 09:03:38 +0000
Message-ID: <490780.c3938484220@nixpkgs.nixlore.dev>
In-Reply-To: <490780@nixpkgs.nixlore.dev>
References: <490780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490780#issuecomment-3938484220
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This apparently broke the build on x86_64-darwin (only):
https://hydra.nixos.org/build/322012946
And that's blocking the `nixpkgs-unstable` channel.
