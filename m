From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gql: skip broken tests
Date: Mon, 23 Nov 2026 23:04:43 +0000
Message-ID: <592292.rc4673215735@nixpkgs.nixlore.dev>
In-Reply-To: <592292.rc4673096286@nixpkgs.nixlore.dev>
References: <592292@nixpkgs.nixlore.dev> <592292.rc4673096286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592292#discussion_r4673215735
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gql/default.nix b/pkgs/development/python-modules/gql/default.nix
> @@ -80,6 +80,11 @@ buildPythonPackage rec {
>      "online"
>    ];
>  
> +  disabledTests = [

thanks I had staged the commit and forgot to push 🤦🏻
