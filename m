From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdisplay-info_0_2: drop
Date: Tue, 04 Aug 2026 13:43:51 +0000
Message-ID: <549132.r4855163968@nixpkgs.nixlore.dev>
In-Reply-To: <549132@nixpkgs.nixlore.dev>
References: <549132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549132#pullrequestreview-4855163968
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

makes sense, but we should add a `throw` alias in `pkgs/top-level/aliases.nix` with a message something like `'libdisplay-info_0_2' has been removed as it is was unused in Nixpkgs. Consider upgrading to 'libdisplay-info_0_3' or 'libdisplay-info' instead.`
