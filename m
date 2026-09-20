From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kata-runtime: make the package updateable by nixpkgs-update
Date: Sun, 20 Sep 2026 18:03:18 +0000
Message-ID: <565277.rc4057653008@nixpkgs.nixlore.dev>
In-Reply-To: <565277.r5261306976@nixpkgs.nixlore.dev>
References: <565277@nixpkgs.nixlore.dev> <565277.r5261306976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565277#discussion_r4057653008
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kata-runtime/update.sh b/pkgs/by-name/ka/kata-runtime/update.sh

Why do you need an extra script here? Will `nix-update-script { extraArgs = [ "--subpackage=kata-images" ]; };` not do the job?
