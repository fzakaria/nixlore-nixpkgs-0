From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] complexipy: init at 5.6.1
Date: Wed, 24 Jun 2026 14:09:37 +0000
Message-ID: <534673.rc3467725254@nixpkgs.nixlore.dev>
In-Reply-To: <534673.patch.9392f894ee8f@nixpkgs.nixlore.dev>
References: <534673@nixpkgs.nixlore.dev> <534673.patch.9392f894ee8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534673#discussion_r3467725254
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/complexipy/default.nix b/pkgs/development/python-modules/complexipy/default.nix

`finalAttrs` replaces `rec` and integrates with the override system. 
```suggestion
buildPythonPackage (finalAttrs: {
```
