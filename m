From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.fuzzywuzzy: migrate to pyproject, enable __structuredAttrs, use finalAttrs, enable tests
Date: Fri, 26 Jun 2026 22:13:42 +0000
Message-ID: <535254.rc3484372691@nixpkgs.nixlore.dev>
In-Reply-To: <535254.patch.87ce5e1f34d2@nixpkgs.nixlore.dev>
References: <535254@nixpkgs.nixlore.dev> <535254.patch.87ce5e1f34d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535254#discussion_r3484372691
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fuzzywuzzy/default.nix b/pkgs/development/python-modules/fuzzywuzzy/default.nix
> @@ -31,4 +40,4 @@ buildPythonPackage rec {
>      license = lib.licenses.gpl2;

licenses.gpl2 is deprecated, either gpl2Only or gpl2Plus should be specified
