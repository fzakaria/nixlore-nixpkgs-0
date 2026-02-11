From: "dpc" <dpc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ssh-agent-switcher: init at 1.0.1 (plus shtk: init shtk at 1.7)
Date: Wed, 11 Feb 2026 06:13:30 +0000
Message-ID: <487983.rc2791585082@nixpkgs.nixlore.dev>
In-Reply-To: <487983.patch.e62354452eb7@nixpkgs.nixlore.dev>
References: <487983@nixpkgs.nixlore.dev> <487983.patch.e62354452eb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487983#discussion_r2791585082
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/ssh-agent-switcher/package.nix b/pkgs/by-name/ss/ssh-agent-switcher/package.nix

BTW. I've noticed this pattern in some other Rust packages, where they take version, hash and cargoHash as arguments with default values, which makes changing them much easier with `override` I think, as buildRustPackage is not very `.overrideAttrs` friendly.
