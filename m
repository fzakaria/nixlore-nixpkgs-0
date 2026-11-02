From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] redumper: 726 -> 770, modernize
Date: Mon, 02 Nov 2026 22:08:27 +0000
Message-ID: <572787.rc4448364296@nixpkgs.nixlore.dev>
In-Reply-To: <572787.patch.2572f308f30c@nixpkgs.nixlore.dev>
References: <572787@nixpkgs.nixlore.dev> <572787.patch.2572f308f30c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572787#discussion_r4448364296
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/redumper/package.nix b/pkgs/by-name/re/redumper/package.nix

Do we know whether anything actually depends on using specifically `llvmPackages.libcxxStdenv`, or is using `llvmPackages.stdenv` enough?

It builds for me like that, so I'd guess it should be fine.
