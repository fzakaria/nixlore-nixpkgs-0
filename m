From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] biome: added schema to build-result
Date: Mon, 05 Jan 2026 07:04:36 +0000
Message-ID: <476453.c3709184228@nixpkgs.nixlore.dev>
In-Reply-To: <476453@nixpkgs.nixlore.dev>
References: <476453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476453#issuecomment-3709184228
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The problem with treefmt had nothing to do with the upstream version bump causing the schemas to be out of sync, as far as I know: the problem was that the content served at the schema URL had changed, even when the URL stayed the same.
> 
> The PR you linked above was reverted as part of #458791.
> 
> This may be a good idea still, but if it is, the treefmt hash issue doesn't have much to do with it.

It's probably best to upstream the schema, in case if there needs to be validation on the schema.
Also the pr I linked removed the validation, because of the hash mismatch issue this time it is upstreamed so it won't be a problem so long as you in the flake `input.nixpkgs.follows = "nixpkgs";`
