From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/config/lix: init
Date: Mon, 22 Sep 2025 20:47:07 +0000
Message-ID: <445223.c3321438799@nixpkgs.nixlore.dev>
In-Reply-To: <445223@nixpkgs.nixlore.dev>
References: <445223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445223#issuecomment-3321438799
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another thing: When testing the existing override, a friend of mine failed because [the direnv module has it's own override](https://github.com/NixOS/nixpkgs/blob/9c41b9d4b3e1820f34ad77b4f41f8970c37ada6a/nixos/modules/programs/direnv.nix#L74) which led to an infinite recursion error. Is that something we can do anything about here, or does this have to be fixed / changed in the NixOS module anyway?
