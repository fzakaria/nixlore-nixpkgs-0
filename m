From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs.config option having unintuitive merging semantic
Date: Sun, 07 Dec 2025 13:57:40 +0000
Message-ID: <468647.c3622115088@nixpkgs.nixlore.dev>
In-Reply-To: <468647@nixpkgs.nixlore.dev>
References: <468647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468647#issuecomment-3622115088
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nixpkgs.config` is not subject to the normal merging lib.mkMerge semantic.

Sure, revive and fix
* #330753.

Related:
* #396595

> I would like to see this option being merged with `lib.types.functionTo lib.types.boolByOr`, so we merge these definitions point-wise returning true on any predicate satisfied

covered by
* #197325
