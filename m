From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openfoam: init at 2512
Date: Mon, 22 Jun 2026 20:11:51 +0000
Message-ID: <524003.rc3455147986@nixpkgs.nixlore.dev>
In-Reply-To: <524003.patch.f5686315ecfe@nixpkgs.nixlore.dev>
References: <524003@nixpkgs.nixlore.dev> <524003.patch.f5686315ecfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524003#discussion_r3455147986
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openfoam-unwrapped/package.nix b/pkgs/by-name/op/openfoam-unwrapped/package.nix

Should this test be in the wrapped derivation? As it is written right now it complains about a few things such as being unable to find openmpi.
