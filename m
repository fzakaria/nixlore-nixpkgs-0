From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests.fetchRepoProject: init
Date: Sat, 26 Sep 2026 18:05:03 +0000
Message-ID: <560963.rc4112252928@nixpkgs.nixlore.dev>
In-Reply-To: <560963.rc4111193440@nixpkgs.nixlore.dev>
References: <560963@nixpkgs.nixlore.dev> <560963.rc4111193440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560963#discussion_r4112252928
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchrepoproject/tests.nix b/pkgs/build-support/fetchrepoproject/tests.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  # use different manifest in repo
> +  sel4test-manifestName = testers.invalidateFetcherByDrvHash fetchRepoProject {
> +    name = "sel4test-manifestName";
> +    manifest = "https://github.com/seL4/sel4test-manifest.git";
> +    manifestName = "master.xml";
> +    rev = "refs/tags/16.0.0";
> +    hash = "sha256-H8hxCCa4etdh8+4dSA91mr7BnqvaJsK3Bdik9dx3vSI=";

Replaced with https://github.com/seL4/refos-manifest.git which uses only pinned revs in working.xml
