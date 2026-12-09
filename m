From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests.fetch{git,FromGitHub}: correct .git cleanup
Date: Wed, 09 Dec 2026 19:19:35 +0000
Message-ID: <596048.rc4862252581@nixpkgs.nixlore.dev>
In-Reply-To: <596048.rc4850249504@nixpkgs.nixlore.dev>
References: <596048@nixpkgs.nixlore.dev> <596048.rc4850249504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596048#discussion_r4862252581
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/tests.nix b/pkgs/build-support/fetchgit/tests.nix
> @@ -97,12 +97,15 @@
>      name = "submodule-deep-source";
>      url = "https://github.com/pineapplehunter/nix-test-repo-with-submodule";
>      rev = "26473335b84ead88ee0a3b649b1c7fa4a91cfd4a";
> -    sha256 = "sha256-3zWogs6EZBnzUfz6gBnigETTKGYl9KFKFgsy6Bl4DME=";
> +    sha256 = "sha256-rmP8PQT0wJBopdtr/hsB7Y/L1G+ZPdHC2r9LB05Qrj4=";

Ah, I see! Yes, okay, let me have a bit more of a think about how to confirm we're actually doing the right thing here.
