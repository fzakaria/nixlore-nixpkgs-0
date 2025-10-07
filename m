From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: azurite: 3.35.0 fails to build on aarch64-darwin
Date: Tue, 07 Oct 2025 23:16:56 +0000
Message-ID: <449650.c3379008977@nixpkgs.nixlore.dev>
In-Reply-To: <449650@nixpkgs.nixlore.dev>
References: <449650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449650#issuecomment-3379008977
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Downgrading Clang might work (https://github.com/NixOS/nixpkgs/pull/449120).

https://github.com/NixOS/nixpkgs/blob/1c1b8231fe68303f55a7dc91e5896e8123647006/pkgs/by-name/vs/vsce/package.nix#L35
