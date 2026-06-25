From: "Alizter" <Alizter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.findlib: drop compiler references from built closures
Date: Thu, 25 Jun 2026 05:51:58 +0000
Message-ID: <534051.c4796289229@nixpkgs.nixlore.dev>
In-Reply-To: <534051@nixpkgs.nixlore.dev>
References: <534051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534051#issuecomment-4796289229
X-GitHub-Login: Alizter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm a bit confused, I mentioned jump to def is broken for merlin for stdlib functions but everything else should work just fine.
> 
> And to get jump to def back, users would just need to add an overlay and set `dontStripOCamlReferences` on findlib
> 
> ocaml-index seems irrelevant here?

Right, sorry that's not directly relevant here. Was just pointing out it is a cmt consumer and so would break the same way merlin would when stripping references.
