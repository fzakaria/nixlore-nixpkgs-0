From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.imap-tools: 1.11.1 -> 1.12.0
Date: Wed, 15 Apr 2026 15:34:45 +0000
Message-ID: <510171.rc3087619649@nixpkgs.nixlore.dev>
In-Reply-To: <510171.patch.2a8e509e8144@nixpkgs.nixlore.dev>
References: <510171@nixpkgs.nixlore.dev> <510171.patch.2a8e509e8144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510171#discussion_r3087619649
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imap-tools/default.nix b/pkgs/development/python-modules/imap-tools/default.nix
> @@ -8,14 +8,14 @@
>  
>  buildPythonPackage rec {

```suggestion
buildPythonPackage (finalAttrs:
```
nit: update to finalAttrs. Feel free to ignore :)
