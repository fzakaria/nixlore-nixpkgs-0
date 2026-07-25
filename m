From: "vavakado" <vavakado@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {nqp,rakudo, moarvm}: 2026.02 -> 2026.07, zef: 1.0.0 -> 1.1.3
Date: Sat, 25 Jul 2026 00:32:09 +0000
Message-ID: <533924.c5075849400@nixpkgs.nixlore.dev>
In-Reply-To: <533924@nixpkgs.nixlore.dev>
References: <533924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533924#issuecomment-5075849400
X-GitHub-Login: vavakado
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I figured out that it's the OS check (`(BEGIN $*DISTRO.is-win)`) that is causing this error, but since Nix never runs on Windows I can just patch it out.
