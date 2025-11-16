From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.georss-client: modernize
Date: Sun, 16 Nov 2025 03:23:00 +0000
Message-ID: <461859.rc2531077463@nixpkgs.nixlore.dev>
In-Reply-To: <461859.patch.6f61fa27ae23@nixpkgs.nixlore.dev>
References: <461859@nixpkgs.nixlore.dev> <461859.patch.6f61fa27ae23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461859#discussion_r2531077463
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aio-georss-client/default.nix b/pkgs/development/python-modules/aio-georss-client/default.nix
> @@ -53,8 +50,8 @@ buildPythonPackage rec {
>    meta = with lib; {

Also remove `with lib` as you are modernize it?
