From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.torchio: 0.21.2 -> 1.0.1
Date: Mon, 20 Apr 2026 09:12:26 +0000
Message-ID: <505544.rc3109516622@nixpkgs.nixlore.dev>
In-Reply-To: <505544.patch.d6f46e60b01e@nixpkgs.nixlore.dev>
References: <505544@nixpkgs.nixlore.dev> <505544.patch.d6f46e60b01e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505544#discussion_r3109516622
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchio/default.nix b/pkgs/development/python-modules/torchio/default.nix
> @@ -35,14 +37,14 @@
>  
>  buildPythonPackage rec {

```suggestion
buildPythonPackage (finalAttrs: {
```
(nit, feel free to disregard)
