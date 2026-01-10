From: "CathalMullan" <CathalMullan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dioxus-cli: fix missing wasm-bindgen-cli runtime dependency
Date: Sat, 10 Jan 2026 00:04:19 +0000
Message-ID: <478568.rc2677978552@nixpkgs.nixlore.dev>
In-Reply-To: <478568.patch.8fd13fc71bc1@nixpkgs.nixlore.dev>
References: <478568@nixpkgs.nixlore.dev> <478568.patch.8fd13fc71bc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478568#discussion_r2677978552
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dioxus-cli/package.nix b/pkgs/by-name/di/dioxus-cli/package.nix

Should remove the `nix-update-script` usage here now. Since we'll need to keep the wasm-bindgen-cli version synced manually.
