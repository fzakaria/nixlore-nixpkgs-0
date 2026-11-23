From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gql: skip broken tests
Date: Mon, 23 Nov 2026 22:51:44 +0000
Message-ID: <592292.rc4673096286@nixpkgs.nixlore.dev>
In-Reply-To: <592292.patch.e34c5113506c@nixpkgs.nixlore.dev>
References: <592292@nixpkgs.nixlore.dev> <592292.patch.e34c5113506c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592292#discussion_r4673096286
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gql/default.nix b/pkgs/development/python-modules/gql/default.nix
> @@ -80,6 +80,11 @@ buildPythonPackage rec {
>      "online"
>    ];
>  
> +  disabledTests = [

We should add a short comment here with a short reason
