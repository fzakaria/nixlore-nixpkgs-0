From: "CodedNil" <CodedNil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rqbit: init service module
Date: Sat, 24 Jan 2026 22:33:31 +0000
Message-ID: <483071.rc2724672654@nixpkgs.nixlore.dev>
In-Reply-To: <483071.rc2724666739@nixpkgs.nixlore.dev>
References: <483071@nixpkgs.nixlore.dev> <483071.rc2724666739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483071#discussion_r2724672654
X-GitHub-Login: CodedNil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -1385,6 +1385,7 @@ in
>    rosenpass = runTest ./rosenpass.nix;
>    roundcube = runTest ./roundcube.nix;
>    routinator = handleTest ./routinator.nix { };
> +  rqbit = handleTest ./rqbit.nix { };

It was using that originally but the test was erroring as gepbird pointed out, so I investigated and based it on what transmission does.
