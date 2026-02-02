From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ufo-extractor: init at 0.8.1
Date: Mon, 02 Feb 2026 08:45:28 +0000
Message-ID: <482691.rc2753220065@nixpkgs.nixlore.dev>
In-Reply-To: <482691.patch.ea904951aab5@nixpkgs.nixlore.dev>
References: <482691@nixpkgs.nixlore.dev> <482691.patch.ea904951aab5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482691#discussion_r2753220065
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ufo-extractor/default.nix b/pkgs/development/python-modules/ufo-extractor/default.nix

```suggestion
pythonImportsCheck = [ "extractor" ];
```
Just one last change. Otherwise lgtm !
See : https://nixos.org/manual/nixpkgs/stable/#using-pythonimportscheck

EDIT: You should also squash all your `python3Packages.ufo-extractor: ... `commits into one just named : `python3Packages.ufo-extractor: init at 0.8.1`
