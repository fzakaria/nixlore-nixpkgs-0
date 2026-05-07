From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] plover-lapwing-aio: init at 1.5.0
Date: Thu, 07 May 2026 12:33:54 +0000
Message-ID: <517588.rc3201426155@nixpkgs.nixlore.dev>
In-Reply-To: <517588.patch.2fcae69cac2c@nixpkgs.nixlore.dev>
References: <517588@nixpkgs.nixlore.dev> <517588.patch.2fcae69cac2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517588#discussion_r3201426155
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plover-stitching/default.nix b/pkgs/development/python-modules/plover-stitching/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  patches = [
> +    # Make plover-stitching's blackbox test use the current blackbox_test from Plover.
> +    # https://github.com/panathea/plover_stitching/pull/1
> +    (fetchpatch2 {
> +      name = "plover-stitching-test_blackbox-modernization";
> +      url = "https://github.com/panathea/plover_stitching/commit/2751875916f23d42c81602d082fa2fd06a396fb1.patch?full_index=1";
> +      hash = "sha256-AUyEQpQjaqbjruP1WB1kaGr0yAsOx57cZH2IyRy8dG8=";
> +    })

Since this PR is not yet merged, my understanding is that it's nixpkgs's preference to carry a copy of the patch in nixpkgs, since if the branch is e.g. rebased, GitHub might delete the old commit after a while if no branches have it in its history.
