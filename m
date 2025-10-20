From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.keyoxide: migrate from nodePackages
Date: Mon, 20 Oct 2025 20:18:57 +0000
Message-ID: <453924.rc2446025260@nixpkgs.nixlore.dev>
In-Reply-To: <453924.rc2445728996@nixpkgs.nixlore.dev>
References: <453924@nixpkgs.nixlore.dev> <453924.rc2445728996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453924#discussion_r2446025260
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix

Not true because we don't recurse into nodePackages.
