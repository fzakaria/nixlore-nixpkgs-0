From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] draupnir: remove usage of mkYarnPackage, modernize
Date: Mon, 24 Nov 2025 16:58:32 +0000
Message-ID: <463630.c3571801068@nixpkgs.nixlore.dev>
In-Reply-To: <463630@nixpkgs.nixlore.dev>
References: <463630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463630#issuecomment-3571801068
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if now is a good time to figure out cleaning up the package output? ie. I don't think we need $src/src to exist in the output?

Cleaned it up, we only copy the version, lib, node_modules, and package.json. From quick testing(just to see if the binary works, I don't have matrix infra to fully test it on, I did run the nixosTests and they worked though) this seems to work
