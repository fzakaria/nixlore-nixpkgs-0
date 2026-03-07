From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nyxt: 3.12.0 -> 4.0.0
Date: Sat, 07 Mar 2026 13:19:08 +0000
Message-ID: <491363.rc2899722161@nixpkgs.nixlore.dev>
In-Reply-To: <491363.patch.8d25a5b00320@nixpkgs.nixlore.dev>
References: <491363@nixpkgs.nixlore.dev> <491363.patch.8d25a5b00320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491363#discussion_r2899722161
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lisp-modules/packages.nix b/pkgs/development/lisp-modules/packages.nix

Can these dependencies managed by submodules and defined in nyxt package only? 
At early stage, nyxt packages and dependencies are managed with other packages from quicklisp as well. But they are really incompatible with others, and most of them are used by nyxt only. Therefore, we seperated all of them from lisp modules after that.
