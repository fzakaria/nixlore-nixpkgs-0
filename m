From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.feedparser: clean up
Date: Tue, 30 Dec 2025 00:35:05 +0000
Message-ID: <475185.rc2651994234@nixpkgs.nixlore.dev>
In-Reply-To: <475185.patch.3ca354a905b3@nixpkgs.nixlore.dev>
References: <475185@nixpkgs.nixlore.dev> <475185.patch.3ca354a905b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475185#discussion_r2651994234
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/feedparser/default.nix b/pkgs/development/python-modules/feedparser/default.nix
> @@ -13,24 +13,28 @@ buildPythonPackage rec {
>    version = "6.0.12";
>    pyproject = true;
>  
> +  __darwinAllowLocalNetworking = true;
> +
>    disabled = pythonOlder "3.6";

Might be a bit old of a check 👀
