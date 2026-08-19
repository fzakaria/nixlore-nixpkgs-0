From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teamtype: 0.9.1 -> 0.9.2
Date: Wed, 19 Aug 2026 06:11:19 +0000
Message-ID: <553936.rc3810501490@nixpkgs.nixlore.dev>
In-Reply-To: <553936.patch.741c1daf0169@nixpkgs.nixlore.dev>
References: <553936@nixpkgs.nixlore.dev> <553936.patch.741c1daf0169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553936#discussion_r3810501490
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/teamtype/package.nix b/pkgs/by-name/te/teamtype/package.nix

I'm skeptical that adding Neovim and running the full regression tests here is useful. It would probably be just as good to skip those tests. This Nix package doesn't package the Neovim plugin anyway and we'll be working at extracting said plugin from the monorepo into its own repository in upcoming releases. I see some pain in getting the testing set up here, but I don't see the gain from getting those particular tests to pass. No harm done to leave them I guess, they can always be dropped when they are cleaned up upstream.
