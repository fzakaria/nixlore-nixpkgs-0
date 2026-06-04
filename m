From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boost: boost189 -> boost191
Date: Thu, 04 Jun 2026 18:10:01 +0000
Message-ID: <525607.c4624886904@nixpkgs.nixlore.dev>
In-Reply-To: <525607@nixpkgs.nixlore.dev>
References: <525607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525607#issuecomment-4624886904
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No link yet, I just tried building nix on this branch applied on my locally built staging and observed zone id IPv6 parsing breakage.

I see. Since the Nix expression files at [pkgs/tools/package-management/nix](https://github.com/NixOS/nixpkgs/tree/master/pkgs/tools/package-management/nix
) are so complex, I actually don't know how to pin Nix to use an older boost, and since boost191 hasn't reached `master`, it'd be hard to report this at https://github.com/nixos/nix/issues . If you could still try to produce a build log and post it here, we can ask them to do so.
