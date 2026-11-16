From: "twoneis" <twoneis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sable-next-unwrapped, sable-next: init at 26.12.2
Date: Mon, 16 Nov 2026 16:45:41 +0000
Message-ID: <577286.rc4588647302@nixpkgs.nixlore.dev>
In-Reply-To: <577286.rc4527476248@nixpkgs.nixlore.dev>
References: <577286@nixpkgs.nixlore.dev> <577286.rc4527476248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577286#discussion_r4588647302
X-GitHub-Login: twoneis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

This seems like it might be a bit of an issue if upstream cinny decides to change anything about it and cinny maintainers would then have to deal with untangling that. However, the derivation is so small that it's probably fine to deal with it if/when we get there.
