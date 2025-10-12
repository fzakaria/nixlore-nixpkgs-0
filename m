From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rubyPackages_3_3.nokogiri
Date: Sun, 12 Oct 2025 13:24:59 +0000
Message-ID: <449970.c3394403795@nixpkgs.nixlore.dev>
In-Reply-To: <449970@nixpkgs.nixlore.dev>
References: <449970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449970#issuecomment-3394403795
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Worth noting that this blocks pinned nixpkgs update for CI: https://github.com/NixOS/nixpkgs/pull/450451, since we use `actionlint` via treefmt-nix. cc @NixOS/nixpkgs-ci
