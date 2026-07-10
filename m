From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross-Build failure: systemd
Date: Fri, 10 Jul 2026 19:35:37 +0000
Message-ID: <540381.c4938849034@nixpkgs.nixlore.dev>
In-Reply-To: <540381@nixpkgs.nixlore.dev>
References: <540381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540381#issuecomment-4938849034
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm,  `pkgsCross.aarch64-multiplatform.systemd` with nixpkgs 266a3597f538657576ca4b476bb032b68bace284 was still ok, but regressed somewhere until now (4a949ed96684f1cca802f9c344e5dbfd5ba0c887)
