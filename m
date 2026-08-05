From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mautrix-meta: add new instagram mode, fix tests
Date: Wed, 05 Aug 2026 09:29:41 +0000
Message-ID: <549465.c5190061634@nixpkgs.nixlore.dev>
In-Reply-To: <549465@nixpkgs.nixlore.dev>
References: <549465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549465#issuecomment-5190061634
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package marked as broken because it depends on insecure `olm-3.2.16`
But build successfully on x84_64_linux and cross-compile with `pkgsCross.aarch64-multiplatform.mautrix-meta`
