From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.streamLayeredImage: fix enableFakechroot
Date: Wed, 30 Jul 2025 13:28:59 +0000
Message-ID: <429601.c3136363432@nixpkgs.nixlore.dev>
In-Reply-To: <429601@nixpkgs.nixlore.dev>
References: <429601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429601#issuecomment-3136363432
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One alternative is to put `noDumpEnvVars=1` before the sourcing of `$stdenv/setup`. Not sure that is appropriate though, since it is building and just happen to wrap the build inside proot.
