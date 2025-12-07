From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nebula: add PKCS#11 support with passthru tests
Date: Sun, 07 Dec 2025 13:18:31 +0000
Message-ID: <468346.c3622049444@nixpkgs.nixlore.dev>
In-Reply-To: <468346@nixpkgs.nixlore.dev>
References: <468346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468346#issuecomment-3622049444
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build -E '(import ./. {}).pkgs.nebula.override { withPkcs11 = false; }'`
