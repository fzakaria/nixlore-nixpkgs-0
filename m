From: "behrangsa" <behrangsa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ytdl-sub-2025.11.18: Tries to run integration tests (unsafe, and non deterministic)
Date: Thu, 12 Feb 2026 17:41:37 +0000
Message-ID: <487210.c3892394013@nixpkgs.nixlore.dev>
In-Reply-To: <487210@nixpkgs.nixlore.dev>
References: <487210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/487210#issuecomment-3892394013
X-GitHub-Login: behrangsa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Depends on the the branch/channel you use. If you're on `nixos-25.11` then I think packages like these should already be available in the binary cache. Of course assuming you use exactly the package as declared in nixpkgs without any overrides

Yes, I was/am on nixos-25.11. When I reported this issue, `sudo nixos-rebuild switch --upgrade` was triggering a local build. Now that I ran it again, it downloaded the binaries.

PS: My `configuration.nix` is very basic and I don't use any overlays or any overrides.
