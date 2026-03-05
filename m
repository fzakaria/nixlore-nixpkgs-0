From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cinny-unwrapped: 4.10.3 -> 4.10.5, cinny-desktop: 4.10.2 -> 4.10.5
Date: Thu, 05 Mar 2026 17:43:50 +0000
Message-ID: <492738.c4006639726@nixpkgs.nixlore.dev>
In-Reply-To: <492738@nixpkgs.nixlore.dev>
References: <492738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492738#issuecomment-4006639726
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, here's an example:

https://github.com/NixOS/nixpkgs/blob/1bda871606bed7dbe34d7a1b4e333a1c1e056087/pkgs/by-name/pu/pulumi/package.nix#L144-L158

Key thing here is `passthru.updateScript = _experimental-update-script-combinators.sequence [ ... ]`.
