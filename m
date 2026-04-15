From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.simple-salesforce: unbreak
Date: Wed, 15 Apr 2026 15:46:07 +0000
Message-ID: <510056.rc3087687178@nixpkgs.nixlore.dev>
In-Reply-To: <510056.patch.ee1c008ef496@nixpkgs.nixlore.dev>
References: <510056@nixpkgs.nixlore.dev> <510056.patch.ee1c008ef496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510056#discussion_r3087687178
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/simple-salesforce/default.nix b/pkgs/development/python-modules/simple-salesforce/default.nix

```suggestion
buildPythonPackage (finalAttrs: {
```
nit; feel free to ignore :)
