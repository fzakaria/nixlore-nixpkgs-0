From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build aarch64-linux flake
Date: Thu, 18 Dec 2025 04:24:11 +0000
Message-ID: <471282.c3668302151@nixpkgs.nixlore.dev>
In-Reply-To: <471282@nixpkgs.nixlore.dev>
References: <471282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471282#issuecomment-3668302151
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You'll want `--no-reexec` and to use `build` not `switch` at a minimum - start there.

You may also need to set up binfmt depending on how your config is structured (emulated compilation vs cross-compilation). To answer that further, we'd need to see your config.
