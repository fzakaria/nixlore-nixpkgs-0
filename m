From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildDunePackage: the OCaml compiler is being detected as a runtime dependency for some packages
Date: Thu, 05 Feb 2026 09:58:32 +0000
Message-ID: <484653.c3852436190@nixpkgs.nixlore.dev>
In-Reply-To: <484653@nixpkgs.nixlore.dev>
References: <484653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484653#issuecomment-3852436190
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i think this is asking when would anyone be using a library compiled say 5.3 in a 5.4 environment? they can't even if they want to

this issue is more like addressing why the full compiler closure got pulled into downstream closure even though the what's in /nix/store/xxx-ocaml-xxx/bin/ is never used

imo the solution should be as easy as what mdx is currently doing:

https://github.com/NixOS/nixpkgs/blob/00c21e4c93d963c50d4c0c89bfa84ed6e0694df2/pkgs/development/ocaml-modules/mdx/default.nix#L63L67
