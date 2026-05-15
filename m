From: "permahorse" <permahorse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] houdini: update link to download requireFile
Date: Fri, 15 May 2026 15:24:36 +0000
Message-ID: <519775.c4461067063@nixpkgs.nixlore.dev>
In-Reply-To: <519775@nixpkgs.nixlore.dev>
References: <519775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519775#issuecomment-4461067063
X-GitHub-Login: permahorse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nixpgks-style way of doing things like installing labs (and maybe other plugins) would be to organize a function to generate final derivations similar to nixpkgs' own `python313.withPackages` 
then creating environment with houdini and labs would be something like `houdini.withPackages (ps: [ ps.sidefxLabs ])`
I had this idea in my head for some time, but that would add quite a bit of maintenance work, and it did not feel like many people use houdini from nixpkgs to justify the effort. 

maybe i should experiment with this in my flake, and then port a stable solution back to nixpkgs
