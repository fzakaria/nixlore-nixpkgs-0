From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.unidic: modernize and migrate to pyproject
Date: Fri, 22 May 2026 13:18:28 +0000
Message-ID: <522861.rc3288630962@nixpkgs.nixlore.dev>
In-Reply-To: <522861.patch.6d6857476e93@nixpkgs.nixlore.dev>
References: <522861@nixpkgs.nixlore.dev> <522861.patch.6d6857476e93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522861#discussion_r3288630962
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unidic/default.nix b/pkgs/development/python-modules/unidic/default.nix

I dont see `platformdirs` within the `setup.cfg`, can you check if it is still needed?
