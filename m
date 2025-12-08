From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions.nix_2_31: Add tarball fetcher URL check patch
Date: Mon, 08 Dec 2025 17:41:22 +0000
Message-ID: <469049.c3628227663@nixpkgs.nixlore.dev>
In-Reply-To: <469049@nixpkgs.nixlore.dev>
References: <469049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469049#issuecomment-3628227663
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm having trouble reproducing this on both Linux and the nix-community builder. Maybe you can take a look?

Probably that a because neither lix nor nix now include the derivation name in the top level build directory to work around the socket sun_path length limitations on Darwin.
