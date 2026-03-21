From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.modules: default to `emptyValue`
Date: Sat, 21 Mar 2026 18:06:34 +0000
Message-ID: <500104.c4103859662@nixpkgs.nixlore.dev>
In-Reply-To: <500104@nixpkgs.nixlore.dev>
References: <500104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500104#issuecomment-4103859662
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i've pushed an update to ensure this change would be reflected in docs as well - thanks to @hsjobeki for suggesting how to tackle this.

that is, `(cd nixos/; nix-build release.nix -A manual.x86_64-linux --show-trace)` will now have such empty defaults listed as a fallback `default` in `options.html`.
