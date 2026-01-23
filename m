From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nufmt: 0-unstable-2025-06-19 -> 0-unstable-2025-12-29
Date: Fri, 23 Jan 2026 01:18:39 +0000
Message-ID: <482140.rc2719230765@nixpkgs.nixlore.dev>
In-Reply-To: <482140.rc2715378874@nixpkgs.nixlore.dev>
References: <482140@nixpkgs.nixlore.dev> <482140.rc2715378874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482140#discussion_r2719230765
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/nufmt/package.nix b/pkgs/by-name/nu/nufmt/package.nix
> @@ -3,31 +3,23 @@
> [...]
> -  cargoHash = "sha256-KDXC2/1GcJL6qH+L/FzzQCA7kJigtKOfxVDLv5qXYao=";
> -
> -  # NOTE: Patch follows similar intention upstream https://github.com/nushell/nufmt/commit/35962223fbd4c1a924b4ccfb8c7ad81fe2863b86
> -  postPatch = ''
> -    substituteInPlace tests/main.rs --replace-fail \
> -      'const TEST_BINARY: &str = "target/debug/nufmt";' \
> -      'const TEST_BINARY: &str = "target/${stdenv.hostPlatform.rust.rustcTarget}/release/nufmt";'
> -  '';

Oops, been a long time since I looked at this program. I read it like the associated github commit was something pending for a merge. I saw the merged and removed the patch. Looks like I was just fixing the nix build in the upstream flake... lol
