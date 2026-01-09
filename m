From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: remove myself as maintainer from reflex-frp and obsidian packages
Date: Fri, 09 Jan 2026 12:17:55 +0000
Message-ID: <477850.c3728680237@nixpkgs.nixlore.dev>
In-Reply-To: <477850@nixpkgs.nixlore.dev>
References: <477850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477850#issuecomment-3728680237
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For this specific case, I think a clear error message would have helped. Something that checks whether nixfmt is available in PATH at the beginning of the script and if it's not just error out with an explanation of what to do (run nix-shell).
