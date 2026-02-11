From: "GideonWolfe" <GideonWolfe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/lib: make-ext4-fs.nix creates FS with insufficient size
Date: Wed, 11 Feb 2026 23:32:37 +0000
Message-ID: <473135.c3887813929@nixpkgs.nixlore.dev>
In-Reply-To: <473135@nixpkgs.nixlore.dev>
References: <473135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473135#issuecomment-3887813929
X-GitHub-Login: GideonWolfe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just an update here, I majorly refactored my flake, and have since been able to build SD images just fine. I was doing some silly things like storing wallpapers in my main flake, which could contribute to some strange behavior.
