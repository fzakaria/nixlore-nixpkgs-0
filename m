From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/nixos-render-docs: replace inline tocs with collapsible sidebar
Date: Mon, 06 Jul 2026 18:09:22 +0000
Message-ID: <537810.c4896116412@nixpkgs.nixlore.dev>
In-Reply-To: <537810@nixpkgs.nixlore.dev>
References: <537810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537810#issuecomment-4896116412
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those are the cli flags, if you specify them you get `_DeprecatedDepthFlag` errors.

The nix-darwin problem is resolved by merging https://github.com/nix-darwin/nix-darwin/pull/1819
If you know some of the nix-darwin maintainers try pinging them
