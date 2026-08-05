From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] biome: expose json schema over `passthru.jsonschema`
Date: Wed, 05 Aug 2026 05:04:55 +0000
Message-ID: <549232.c5187771881@nixpkgs.nixlore.dev>
In-Reply-To: <549232@nixpkgs.nixlore.dev>
References: <549232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549232#issuecomment-5187771881
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > you can already access the schema via `"${pkgs.biome}/share/schema.json"`
> 
> I know, but exposing the schema through `passthru` is getting more common and prevents typing a string path. This is just an 'optimization'.

I see nothing wrong with this pr, it has benefits if the API changes like having a separate output for it like some packages have doc and output. So this exactly follows the `success over at all costs` which makes what nix is good for. 

Also thanks @roberth for sharing the podcast to me ❤️ , I have now applied to everything I do with nix!
