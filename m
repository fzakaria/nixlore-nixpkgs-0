From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems: Adjust stdenv.*Platform.rust.rustcTargetSpec for ELFv2 glibc ppc64
Date: Sun, 19 Apr 2026 09:57:27 +0000
Message-ID: <493084.c4275656032@nixpkgs.nixlore.dev>
In-Reply-To: <493084@nixpkgs.nixlore.dev>
References: <493084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493084#issuecomment-4275656032
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will sadly be broken by https://github.com/NixOS/nixpkgs/pull/510674, which deprecates JSON target specs :(
