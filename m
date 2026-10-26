From: "wariuccio" <wariuccio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: duckdb, aarch64 on hydra: log limit exceeded
Date: Mon, 26 Oct 2026 10:13:44 +0000
Message-ID: <570642.c6413513877@nixpkgs.nixlore.dev>
In-Reply-To: <570642@nixpkgs.nixlore.dev>
References: <570642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570642#issuecomment-6413513877
X-GitHub-Login: wariuccio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am still seeing the issue in Hydra https://hydra.nixos.org/job/nixos/unstable/nixpkgs.duckdb.aarch64-linux
Is this a matter of waiting for the commit to propagate to `unstable` (According to https://ocfox.me/nixpkgs-tracker?pr=569926 it's there, not sure if Hydra has already picked it up) or do we need to fix also something else?
