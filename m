From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mumble: 1.5.939 -> 1.6.0-alpha2
Date: Mon, 16 Mar 2026 17:52:44 +0000
Message-ID: <495932.rc2941991222@nixpkgs.nixlore.dev>
In-Reply-To: <495932.rc2937837245@nixpkgs.nixlore.dev>
References: <495932@nixpkgs.nixlore.dev> <495932.rc2937837245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495932#discussion_r2941991222
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mumble/default.nix b/pkgs/applications/networking/mumble/default.nix

[Looking at the linked bug report](https://github.com/mumble-voip/mumble/issues/6816) it seems that the script needs an additional argument `--no-overlay` to fix this.
