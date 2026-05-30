From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flightcore: init at 3.2.2
Date: Sat, 30 May 2026 03:34:27 +0000
Message-ID: <506992.rc3327963356@nixpkgs.nixlore.dev>
In-Reply-To: <506992.patch.957bc4efe132@nixpkgs.nixlore.dev>
References: <506992@nixpkgs.nixlore.dev> <506992.patch.957bc4efe132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506992#discussion_r3327963356
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flightcore/package.nix b/pkgs/by-name/fl/flightcore/package.nix

Any reason this can't use `lib.platforms.all`? I don't see anything that should preclude non-amd64 and non-linux?
