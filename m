From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rqbit: init service module
Date: Sat, 24 Jan 2026 22:24:28 +0000
Message-ID: <483071.rc2724666739@nixpkgs.nixlore.dev>
In-Reply-To: <483071.patch.084807da0fbd@nixpkgs.nixlore.dev>
References: <483071@nixpkgs.nixlore.dev> <483071.patch.084807da0fbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483071#discussion_r2724666739
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -1385,6 +1385,7 @@ in
>    rosenpass = runTest ./rosenpass.nix;
>    roundcube = runTest ./roundcube.nix;
>    routinator = handleTest ./routinator.nix { };
> +  rqbit = handleTest ./rqbit.nix { };

This should be using runTest
