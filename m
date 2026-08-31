From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodebb: init at 4.15.1
Date: Mon, 31 Aug 2026 22:24:14 +0000
Message-ID: <556079.rc3898950393@nixpkgs.nixlore.dev>
In-Reply-To: <556079.patch.90784f7ab8c3@nixpkgs.nixlore.dev>
References: <556079@nixpkgs.nixlore.dev> <556079.patch.90784f7ab8c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556079#discussion_r3898950393
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -1235,6 +1235,17 @@ in
>    nixseparatedebuginfod2 = runTest ./nixseparatedebuginfod2.nix;
>    nmtrust = runTest ./nmtrust.nix;
>    node-red = runTest ./node-red.nix;
> +  nodebb = runTest {

i would prefer having the tests in an extra commit for the PR
