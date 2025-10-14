From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] various: replace `systemd.services.<name>.{script,preStart}` with `ExecStart{,Pre}`
Date: Tue, 14 Oct 2025 15:38:22 +0000
Message-ID: <448763.rc2429634417@nixpkgs.nixlore.dev>
In-Reply-To: <448763.rc2404594087@nixpkgs.nixlore.dev>
References: <448763@nixpkgs.nixlore.dev> <448763.rc2404594087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448763#discussion_r2429634417
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/blockchain/ethereum/geth.nix b/nixos/modules/services/blockchain/ethereum/geth.nix

The nixos test seems to be running fine, but I guess it's not using all the options.
