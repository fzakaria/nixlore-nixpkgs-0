From: "leana8959" <leana8959@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: {withPackage,rocq-core} should use coq from the scope
Date: Wed, 09 Sep 2026 06:20:52 +0000
Message-ID: <561336.rc3965248065@nixpkgs.nixlore.dev>
In-Reply-To: <561336.rc3964824908@nixpkgs.nixlore.dev>
References: <561336@nixpkgs.nixlore.dev> <561336.rc3964824908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561336#discussion_r3965248065
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/coq-packages.nix b/pkgs/top-level/coq-packages.nix

Nice catch, just fixed it. I also checked for other usages of `coq` and this is the last one.
