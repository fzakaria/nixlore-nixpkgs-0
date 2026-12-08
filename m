From: "dnr" <dnr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-rebuild-ng: inject nixosVersionSuffix instead of writing .version-suffix
Date: Tue, 08 Dec 2026 13:50:44 +0000
Message-ID: <580966.c7519055129@nixpkgs.nixlore.dev>
In-Reply-To: <580966@nixpkgs.nixlore.dev>
References: <580966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580966#issuecomment-7519055129
X-GitHub-Login: dnr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW: I'm using nixos-rebuild with --file for a custom entrypoint, but the nixpkgs itself is in the store and already has a `.version-suffix`. So.. I don't need this.
