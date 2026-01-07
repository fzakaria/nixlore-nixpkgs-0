From: "schickling" <schickling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: tailscale
Date: Wed, 07 Jan 2026 09:56:47 +0000
Message-ID: <474731.c3718101812@nixpkgs.nixlore.dev>
In-Reply-To: <474731@nixpkgs.nixlore.dev>
References: <474731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474731#issuecomment-3718101812
X-GitHub-Login: schickling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seeing this on macOS (nix-darwin flake builds). Tailscale test suite fails on Darwin with tsconsensus timeouts during doCheck. Local workaround: override tailscale to set doCheck=false and doInstallCheck=false on Darwin to unblock darwin-rebuild. Happy to share logs if useful.

_(Comment posted on behalf of @schickling via Codex)_
