From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] llama-swap: init at 156, nixos/llama-swap: init module
Date: Sun, 31 Aug 2025 16:12:23 +0000
Message-ID: <431871.c3240247665@nixpkgs.nixlore.dev>
In-Reply-To: <431871@nixpkgs.nixlore.dev>
References: <431871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431871#issuecomment-3240247665
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@06kellyjac You might want to take a look at how the UI is handled in https://github.com/NixOS/nixpkgs/pull/417516. It builds it separately fromt he go module.

I think it is simpler as you can re-use `buildNpmPackage` and don't need to add npm machinery into `buildGoModule`.

@podium868909 I hope you are OK if we focus the effort for the package in this PR. Ideally we can also include https://github.com/NixOS/nixpkgs/pull/417516/commits/1fdfe7f6b886a8576c841c400302fb6694533002 here.
