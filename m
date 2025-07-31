From: "bryanhonof" <bryanhonof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.mcp: 1.9.4 -> 1.12.2, and fix dependent packages build failures
Date: Thu, 31 Jul 2025 00:00:21 +0000
Message-ID: <428733.c3138175186@nixpkgs.nixlore.dev>
In-Reply-To: <428733@nixpkgs.nixlore.dev>
References: <428733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428733#issuecomment-3138175186
X-GitHub-Login: bryanhonof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I found why you were getting that one error.
It's coming from the home-assistant component test: https://github.com/NixOS/nixpkgs/blob/e5b6260eb9c628201ba3341a0d6d2b7af2fee2e4/pkgs/servers/home-assistant/default.nix#L143-L150
