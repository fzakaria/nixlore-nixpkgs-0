From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/75] various: lib usage improvements
Date: Mon, 27 Oct 2025 09:48:18 +0000
Message-ID: <445357.c3450387961@nixpkgs.nixlore.dev>
In-Reply-To: <445357@nixpkgs.nixlore.dev>
References: <445357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445357#issuecomment-3450387961
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Out of curiosity. Did you use some kind of static linter?

No, unfortunately I don't have any fancy automatic tooling for this. I ripgrepped around with some increasingly large regexes and used nix flake check + nixpkgs-review + building some one-off nixos tests to try to ensure that everything is still correct.

Please note that there is some unresolved discussion as to whether these should be merged at #455789
