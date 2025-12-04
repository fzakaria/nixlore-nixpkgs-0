From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mmengine: disable tests that fail due to resource conflicts on Darwin
Date: Thu, 04 Dec 2025 05:52:18 +0000
Message-ID: <467624.rc2587670380@nixpkgs.nixlore.dev>
In-Reply-To: <467624.patch.6e2d82abb477@nixpkgs.nixlore.dev>
References: <467624@nixpkgs.nixlore.dev> <467624.patch.6e2d82abb477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467624#discussion_r2587670380
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mmengine/default.nix b/pkgs/development/python-modules/mmengine/default.nix

I suggest you also remove this and disable all tests that require it.
