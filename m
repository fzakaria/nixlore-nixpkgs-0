From: "KirilMihaylov" <KirilMihaylov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] waterfox: init at 6.7.10
Date: Fri, 19 Jun 2026 08:57:13 +0000
Message-ID: <475318.rc3441371663@nixpkgs.nixlore.dev>
In-Reply-To: <475318.patch.471527fa2f5a@nixpkgs.nixlore.dev>
References: <475318@nixpkgs.nixlore.dev> <475318.patch.471527fa2f5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475318#discussion_r3441371663
X-GitHub-Login: KirilMihaylov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waterfox-unwrapped/package.nix b/pkgs/by-name/wa/waterfox-unwrapped/package.nix

This will butcher the whole point of Waterfox. Please at least remove those files with patches and make sure those settings are translated to `buildMozillaMach` options. Otherwise this will just be mostly rebranded Firefox.
